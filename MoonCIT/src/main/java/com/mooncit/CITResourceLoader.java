package com.mooncit;

import net.fabricmc.fabric.api.resource.ResourceManagerHelper;
import net.fabricmc.fabric.api.resource.SimpleSynchronousResourceReloadListener;

import net.minecraft.server.packs.resources.ResourceManager;
import net.minecraft.server.packs.PackType;
import net.minecraft.resources.ResourceLocation;

public class CITResourceLoader implements SimpleSynchronousResourceReloadListener {

    @Override
    public ResourceLocation getFabricId() {
        return new ResourceLocation("mooncit", "cit_loader");
    }

    @Override
    public void reload(ResourceManager manager) {
        System.out.println("MoonCIT: scanning CIT properties...");

        ResourceManagerHelper.get(PackType.CLIENT_RESOURCES)
                .registerReloadListener(this);
    }
}