Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437048;
	b=T6Xh25kjHDloABG2yLrSaI9Sn00trPdKfDG96iHgBdigCmJkO9pu5sX9Pq4sl8zfGTkB
	 IXku2rR2biyORH0N+TPY6wA05498Jnxd0j0Q+TiqiIqZCB4tpROkaoNq8S4at64bFoP5p
	 BdVHooAgHU73P40eg++cbMnDWld1v0gCRgRIDJ07Almnm8wL9VUi8/Tkv+PZSFFC/gvnU
	 FqvTjV0uvh+6TXYymm0omAa7oF3myo8swB1gE8DwNT2yOIECX+a/qfRGFglrk8Ze+ZLmA
	 +bt1xmomEGMEQE+X2ayp1p+rkIY/ipAPB2e3yRy2M0Vw2XLANlKoI6WrDi9EtZlu1mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437048;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:
	 X-Spam-Level;
	bh=XFyapOif8uDxuar3JgxTgzmZLY2COgv21C37fFxaLMM=;
	b=PHIsi8DWDnAyJy+kp7xYhObnFyjBdJOOmrVsfSVLtSH+Zi2NJVIzzFxo5nSUu3wr5WJV
	 YfzKXiHoFW8JdKW+Vi94xS9/6HgTAF3jCHZPi1Sgspa1BMTYhd8j8VjVKSVToEZ9ERcSG
	 vzmZ2ioaHX7k1/UWGOH1J1GHMzbuZkcV4f0fi5E4evZRZC6qTVSN1Z0S4lCcg6ALwI16+
	 gaO9MP3wYfw6YiNkxs7j0WVcvj5Vlaiz4CvsjsWhGXyIREZTKbKlTlQVr4DSo1QmDlfuy
	 fBs1VJSop4TdevXdQaDJrfQ65zaju+7epyCIn+GKcOzXqZk3Zv9GI2xO+/QuXogBZTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dEa+1zhR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9N02Dy3i;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dEa+1zhR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9N02Dy3i;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F599606A680
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F599606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dEa+1zhR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9N02Dy3i;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dEa+1zhR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9N02Dy3i
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 952B31F833;
	Wed, 16 Dec 2026 16:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797437020; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XFyapOif8uDxuar3JgxTgzmZLY2COgv21C37fFxaLMM=;
	b=dEa+1zhR47B5rR+OnbbmcjR9/YLNR78O9jVJ7YBE3WvLu8a6B3n0iAH6NKzu6nT44ykrhh
	DGVDbnPkMlrfp8sdmWtdm1ruXpopkcst/tOgJcw5klmYpQ+bVSamTKZLNrYWDwSWVk06Sv
	7JYdtVr4zQBtv8AyhltbO1th6XKL1zk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797437020;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XFyapOif8uDxuar3JgxTgzmZLY2COgv21C37fFxaLMM=;
	b=9N02Dy3iqNczI/qTCdTh4j0sUG/d6/V1NYg2Sk8zVky2vGeq3cL39kx8xIsLykkf+IGYdQ
	rCAYK9R9f+YYxWBw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797437020; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XFyapOif8uDxuar3JgxTgzmZLY2COgv21C37fFxaLMM=;
	b=dEa+1zhR47B5rR+OnbbmcjR9/YLNR78O9jVJ7YBE3WvLu8a6B3n0iAH6NKzu6nT44ykrhh
	DGVDbnPkMlrfp8sdmWtdm1ruXpopkcst/tOgJcw5klmYpQ+bVSamTKZLNrYWDwSWVk06Sv
	7JYdtVr4zQBtv8AyhltbO1th6XKL1zk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797437020;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XFyapOif8uDxuar3JgxTgzmZLY2COgv21C37fFxaLMM=;
	b=9N02Dy3iqNczI/qTCdTh4j0sUG/d6/V1NYg2Sk8zVky2vGeq3cL39kx8xIsLykkf+IGYdQ
	rCAYK9R9f+YYxWBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2C3A71350B;
	Wed, 16 Dec 2026 16:03:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id RZC8LVm2ImutBgAAD6G6ig:T6
	(envelope-from <tzimmermann@suse.de>); Wed, 16 Dec 2026 16:03:40 +0000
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
Subject: [PATCH 5/8] drm/bochs: Use framebuffer damage iterator
Date: Wed, 16 Dec 2026 16:53:46 +0100
Message-ID: <20261216160334.63561-6-tzimmermann@suse.de>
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
	URIBL_BLOCKED(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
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

The bochs driver keeps a copy of the framebuffer data in video memory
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
 drivers/gpu/drm/tiny/bochs.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/tiny/bochs.c b/drivers/gpu/drm/tiny/bochs.c
index c24adbcb77a3..4b73eb14277c 100644
--- a/drivers/gpu/drm/tiny/bochs.c
+++ b/drivers/gpu/drm/tiny/bochs.c
@@ -448,17 +448,16 @@ static void bochs_primary_plane_helper_atomic_update(struct drm_plane *plane,
 	struct drm_device *dev = plane->dev;
 	struct bochs_device *bochs = to_bochs_device(dev);
 	struct drm_plane_state *plane_state = plane->state;
-	struct drm_plane_state *old_plane_state = drm_atomic_get_old_plane_state(state, plane);
 	struct drm_shadow_plane_state *shadow_plane_state = to_drm_shadow_plane_state(plane_state);
 	struct drm_framebuffer *fb = plane_state->fb;
-	struct drm_atomic_helper_damage_iter iter;
+	struct drm_atomic_helper_fb_damage_iter iter;
 	struct drm_rect damage;
 
 	if (!fb || !bochs->stride)
 		return;
 
-	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
-	drm_atomic_for_each_plane_damage(&iter, &damage) {
+	drm_atomic_helper_fb_damage_iter_init(&iter, plane_state);
+	drm_atomic_for_each_fb_damage(&iter, &damage) {
 		struct iosys_map dst = IOSYS_MAP_INIT_VADDR_IOMEM(bochs->fb_map);
 
 		iosys_map_incr(&dst, drm_fb_clip_offset(fb->pitches[0], fb->format, &damage));
-- 
2.56.1

