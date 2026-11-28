package com.ecommerce.search.config;

import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.elasticsearch.client.ClientConfiguration;
import org.springframework.data.elasticsearch.client.elc.ElasticsearchConfiguration;
import org.springframework.data.elasticsearch.repository.config.EnableElasticsearchRepositories;

@Configuration
@EnableElasticsearchRepositories(basePackages = "com.ecommerce.search.repository")
@ComponentScan(basePackages = "com.ecommerce.search.service")
@RequiredArgsConstructor
public class ImperativeClientConfig extends ElasticsearchConfiguration {

    private final ElasticsearchDataConfig elasticsearchConfig;

    @Override
    public ClientConfiguration clientConfiguration() {
        String hostAndPort = elasticsearchConfig.getUrl()
                .replaceFirst("^https?://", "")
                .replaceAll("/+$", "");
        var builder = ClientConfiguration.builder().connectedTo(hostAndPort);
        if (elasticsearchConfig.getUsername() != null && !elasticsearchConfig.getUsername().isBlank()) {
            builder.withBasicAuth(elasticsearchConfig.getUsername(), elasticsearchConfig.getPassword());
        }
        return builder.build();
    }
}
