Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437055;
	b=qzc4GghHqQqqFp+0kvMETweSc9kwxrNGEntxFJt6S86qHY2Mv2NRB+pGkxW1Hk34xZOy
	 C9RLMa/YsGZ6bxAFn+GdGDo4CdDrIZnZvg3ifj9p7LnYHT9+DX/iBRusaw4bW2bF0Zmys
	 Yb0j6FCPv6V6cwYvunnU1kWPdcqXuUu6+Wu9JAv4HowOw1aZox9D8nhdV2TuuCLLBbmGd
	 Z3LzdAQJuD9F3xRn0ZK1ylryqX3bwAMfkQQpHivlsizqUlZYey1JMlCptpcZvAXkBjxU8
	 KE+6fkIqDK81R8x+wgTfslg4bL6UaqKXT1TlPLG7O4ax6s1jDM3A/3yAGYJcjh1PqVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437055;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=QydXODF/F1u8uBZywxCSVemEOvaBDwJRjnzUAu60L+g=;
	b=YzWUeoeSnVhPjkYZuGdi/MzV1Gocs+QBuwJZorurDTN1hHd9ni5nfNwpsAf8tdiapUOg
	 lVCWQPzRnvSNF+cM72ZqRPnoXdrvBhk9D3Dn/BtBideb9feO9Uw5W0D7X2OJlD5rCc8w/
	 7ij3Jf+oBQcOqbz2mSFetCtga5yzFZxK/p5YW5eHGfylweclaYAQW8br1G/g9yfUSxPCc
	 mGVCrAzhcL9W2b/U3Y7PpUBcCcD4UvMqevPyMFbSDehSAFjkG9Lv+UolvzBw9pyt+gZv6
	 KZ0Mg+uXu1eLzuUl9WTvbTDkMNqOnHa6r8gF+VDix5AsJDVBtq6WgVNL1YSRCi0VCmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=AZPbi4pG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=z977jkLI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=AZPbi4pG;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=z977jkLI;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F89A606A326
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F89A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=AZPbi4pG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=z977jkLI;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=AZPbi4pG;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=z977jkLI
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0F2291F845;
	Wed, 16 Dec 2026 16:03:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797437021; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QydXODF/F1u8uBZywxCSVemEOvaBDwJRjnzUAu60L+g=;
	b=AZPbi4pGqaERmLuXe4qB6+uBb6Al+zStEA/WuCBlyThCO3yh209fsfMNFNOJpsui+I1mew
	gJq/4cL6H/cgHQ3Rv7Fv5mi0bvmfhnvhG64KfSWhr0xiBo9u8YgVvHAlP+aMH0eToLyHE7
	o504+REQb6f0KQHMXu6vH/DAtPpkFTo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797437021;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QydXODF/F1u8uBZywxCSVemEOvaBDwJRjnzUAu60L+g=;
	b=z977jkLIHXyIm7vJRNvJoIAoTUYqjfx/4FwXCn6wJZfFrSZTpAHw0DMmWcqGSUNP5eqYdf
	0JRL9tb7ATjryyAQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797437021; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QydXODF/F1u8uBZywxCSVemEOvaBDwJRjnzUAu60L+g=;
	b=AZPbi4pGqaERmLuXe4qB6+uBb6Al+zStEA/WuCBlyThCO3yh209fsfMNFNOJpsui+I1mew
	gJq/4cL6H/cgHQ3Rv7Fv5mi0bvmfhnvhG64KfSWhr0xiBo9u8YgVvHAlP+aMH0eToLyHE7
	o504+REQb6f0KQHMXu6vH/DAtPpkFTo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797437021;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QydXODF/F1u8uBZywxCSVemEOvaBDwJRjnzUAu60L+g=;
	b=z977jkLIHXyIm7vJRNvJoIAoTUYqjfx/4FwXCn6wJZfFrSZTpAHw0DMmWcqGSUNP5eqYdf
	0JRL9tb7ATjryyAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9B8AE13408;
	Wed, 16 Dec 2026 16:03:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id RZC8LVm2ImutBgAAD6G6ig:T7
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
Subject: [PATCH 6/8] drm/cirrus-qemu: Use framebuffer damage iterator
Date: Wed, 16 Dec 2026 16:53:47 +0100
Message-ID: <20261216160334.63561-7-tzimmermann@suse.de>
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
X-Spam-Flag: NO
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[15];
	FREEMAIL_TO(0.00)[redhat.com,linux.intel.com,kernel.org,gmail.com,ffwll.ch,huawei.com,hisilicon.com];
	R_RATELIMIT(0.00)[to_ip_from(RLqirfcw6gnbcr9a9yhi49fhi6)];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Level: 

Use struct drm_atomic_helper_fb_damage_iter and helpers when updating
the framebuffer data in video memory. Replace the current plane damage
iterator.

The cirrus-qemu driver keeps a copy of the framebuffer data in video memory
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
 drivers/gpu/drm/tiny/cirrus-qemu.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/tiny/cirrus-qemu.c b/drivers/gpu/drm/tiny/cirrus-qemu.c
index 98664f573ff8..fe4fa3308f8e 100644
--- a/drivers/gpu/drm/tiny/cirrus-qemu.c
+++ b/drivers/gpu/drm/tiny/cirrus-qemu.c
@@ -335,7 +335,7 @@ static void cirrus_primary_plane_helper_atomic_update(struct drm_plane *plane,
 	struct drm_plane_state *old_plane_state = drm_atomic_get_old_plane_state(state, plane);
 	struct drm_framebuffer *old_fb = old_plane_state->fb;
 	struct iosys_map vaddr = IOSYS_MAP_INIT_VADDR_IOMEM(cirrus->vram);
-	struct drm_atomic_helper_damage_iter iter;
+	struct drm_atomic_helper_fb_damage_iter iter;
 	struct drm_rect damage;
 	int idx;
 
@@ -350,8 +350,8 @@ static void cirrus_primary_plane_helper_atomic_update(struct drm_plane *plane,
 	if (!old_fb || old_fb->pitches[0] != fb->pitches[0])
 		cirrus_pitch_set(cirrus, fb->pitches[0]);
 
-	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
-	drm_atomic_for_each_plane_damage(&iter, &damage) {
+	drm_atomic_helper_fb_damage_iter_init(&iter, plane_state);
+	drm_atomic_for_each_fb_damage(&iter, &damage) {
 		unsigned int offset = drm_fb_clip_offset(fb->pitches[0], fb->format, &damage);
 		struct iosys_map dst = IOSYS_MAP_INIT_OFFSET(&vaddr, offset);
 
-- 
2.56.1

