package com.mooncit;

import net.fabricmc.api.ClientModInitializer;

public class MoonCIT implements ClientModInitializer {

    @Override
    public void onInitializeClient() {
        System.out.println("MoonCIT client loaded!");

        CITResourceLoader.register();
    }
}