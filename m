Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437039;
	b=11HrVr+jOoPiSCkRkyP9WC9knhZ9sVu59A61xcn0V2d9YCjBV689UZgsZ66+FGCv2hHt
	 Z0RkYkEDFWnvGZX85qDcDac+fIXWYdVFyZymaJUJgCpJbhE0oPmJOYsMBEyiAJGxcKyz/
	 GyGsIGEgI6zjshyGcOAiWvGcAKaTKk6dEY4pvSmblvGZIBBIy0DlA1qHuQ6qzT1IYcrQh
	 33EeOt8+0THNL1IkRKMwUallve28WfOir9dayUgvgj0sXn315Jeu44QDEtx71GskAP3lK
	 GiqTDX8zB+mwCH57u7dFBU8SNkQpSxIGFV1DPjJ4BkTTUOUZFPfsfrasRHEPLqDsYVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437039;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:
	 X-Spam-Level;
	bh=en7WQEoF37s+DnMe6hx/sJFlmyiuhxN5r79dlAjnmF0=;
	b=q8mRns7aHlW8YyUMhlHP6LzDUyRz7gcdWQhMNuTO5me2PofwaMNUvkQTEWZivDCub9yM
	 rqEOkxpTQ5YJ5cmWrcvgRO0vhE/CbN58Mq3ryRnET6eQ+ewMWYhIGBkW36u9LagERt18o
	 XURUHMdjw/SiotYE5j75hRdrSu2iqdlyPZH3vHLkBL9BFyqL2spJfSVvq3yqFFp3qDNQ9
	 aYOkm26h5vwR2MGpLSyltI9qTcD6WgjQg30EiqZTq5EMuvizxbUr3CPBQK2RFwjrR9o8O
	 bryLcxO68q0yeb5st45u8S+dV6HBWThinsMjjN6lF70NnNQHZh44Btddo65sNiN42rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k1wKvVhn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OpchuI6a;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k1wKvVhn;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OpchuI6a;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DD9606A320
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DD9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k1wKvVhn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OpchuI6a;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k1wKvVhn;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OpchuI6a
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B2E3821E4E;
	Wed, 16 Dec 2026 16:03:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797437021; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=en7WQEoF37s+DnMe6hx/sJFlmyiuhxN5r79dlAjnmF0=;
	b=k1wKvVhnUUyMJha5j3zesHM01EBKQV0z2yZd8APi6bT6C0sj+v13ok18o+p/Ne3QH0rfyt
	pD2f54iF5G+I5IMRyAerGBDG5EoUdoa70kKKncM2+QhqR7NpxyLBiig0QFHSpAfPpcwdlA
	Oa6F68X3p80tM6aGzfgd6m6lPLEPKAw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797437021;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=en7WQEoF37s+DnMe6hx/sJFlmyiuhxN5r79dlAjnmF0=;
	b=OpchuI6aQ7x67t76Hh8rG4H/NZ1MlbcNlVoX56F0WmSuaS8za69Su8gx+FsKECJ8t+HwND
	TAhc50frVcWtaqAg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797437021; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=en7WQEoF37s+DnMe6hx/sJFlmyiuhxN5r79dlAjnmF0=;
	b=k1wKvVhnUUyMJha5j3zesHM01EBKQV0z2yZd8APi6bT6C0sj+v13ok18o+p/Ne3QH0rfyt
	pD2f54iF5G+I5IMRyAerGBDG5EoUdoa70kKKncM2+QhqR7NpxyLBiig0QFHSpAfPpcwdlA
	Oa6F68X3p80tM6aGzfgd6m6lPLEPKAw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797437021;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=en7WQEoF37s+DnMe6hx/sJFlmyiuhxN5r79dlAjnmF0=;
	b=OpchuI6aQ7x67t76Hh8rG4H/NZ1MlbcNlVoX56F0WmSuaS8za69Su8gx+FsKECJ8t+HwND
	TAhc50frVcWtaqAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 16E131350B;
	Wed, 16 Dec 2026 16:03:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id RZC8LVm2ImutBgAAD6G6ig:T8
	(envelope-from <tzimmermann@suse.de>); Wed, 16 Dec 2026 16:03:41 +0000
From: Thomas Zimmermann <tzimmermann@suse.de>
To: airlied@redhat.com,
	jfalempe@redhat.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	shiyongbang@huawei.com,
	tiantao6@hisilicon.com,
	kong.kongxinwei@hisilicon.com,
	kraxel@redhat.com,
	javierm@redhat.com,
	ville.syrjala@linux.intel.com
Cc: dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH 7/8] drm/hisilicon/hibmc: Use framebuffer damage iterator
Date: Wed, 16 Dec 2026 16:53:48 +0100
Message-ID: <20261216160334.63561-8-tzimmermann@suse.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216160334.63561-1-tzimmermann@suse.de>
References: <20261216160334.63561-1-tzimmermann@suse.de>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[15];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
	FREEMAIL_TO(0.00)[redhat.com,linux.intel.com,kernel.org,gmail.com,ffwll.ch,huawei.com,hisilicon.com];
	RCVD_COUNT_TWO(0.00)[2];
	R_RATELIMIT(0.00)[to_ip_from(RLqirfcw6gnbcr9a9yhi49fhi6)];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

Use struct drm_atomic_helper_fb_damage_iter and helpers when updating
the framebuffer data in video memory. Replace the current plane damage
iterator.

The hibmc driver keeps a copy of the framebuffer data in video memory
for scanout. It updates the data for the current frame in each plane's
atomic_update function. When the plane damage iterator clips the
framebuffer damage areas against the plane geometry, invisible areas
get lost. The framebuffer data in video memory is then out of date.

The plane damage iterator therefore reports the entire plane as damaged
when the plane changes its source area. This triggers an update of the
video memory, but breaks fast hardware panning.

Framebuffer damage iterators solve this by ignoring plane state. The
driver now transfers all framebuffer damage areas in atomic_update.

Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
---
 drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c b/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c
index 7849abd0488e..bf1a934eb201 100644
--- a/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c
+++ b/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c
@@ -107,7 +107,6 @@ static void hibmc_plane_atomic_update(struct drm_plane *plane,
 	struct drm_plane_state *new_state = drm_atomic_get_new_plane_state(state, plane);
 	struct drm_shadow_plane_state *shadow_plane_state = to_drm_shadow_plane_state(new_state);
 	struct drm_framebuffer *fb = new_state->fb;
-	struct drm_plane_state *old_state = drm_atomic_get_old_plane_state(state, plane);
 	u32 gpu_addr = 0;
 	u32 reg;
 	u32 line_l;
@@ -117,10 +116,10 @@ static void hibmc_plane_atomic_update(struct drm_plane *plane,
 
 	if (drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE) == 0) {
 		struct drm_rect damage;
-		struct drm_atomic_helper_damage_iter iter;
+		struct drm_atomic_helper_fb_damage_iter iter;
 
-		drm_atomic_helper_damage_iter_init(&iter, old_state, new_state);
-		drm_atomic_for_each_plane_damage(&iter, &damage) {
+		drm_atomic_helper_fb_damage_iter_init(&iter, new_state);
+		drm_atomic_for_each_fb_damage(&iter, &damage) {
 			struct iosys_map dst[DRM_FORMAT_MAX_PLANES] = {
 				IOSYS_MAP_INIT_VADDR_IOMEM(priv->vram + gpu_addr),
 			};
-- 
2.56.1

