package net.mingsoft.cms.config;

import net.mingsoft.cms.tags.DynamicCommandDirective;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import javax.annotation.PostConstruct;

/**
 * @ClassName net.mingsoft.cms.config.FreemarkerWebConfig
 * @Description
 * @Author yanx
 * @Date 2025/12/1
 **/
@Configuration
public class FreemarkerWebConfig {

    @Autowired
    private freemarker.template.Configuration configuration;

    @Bean
    public DynamicCommandDirective dynamicCommandDirective(){
        return new DynamicCommandDirective();
    }

    @PostConstruct
    public void init(){
        configuration.setSharedVariable("dynamicCommand", dynamicCommandDirective());
    }

}
