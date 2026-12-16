Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401489;
	b=0gSWtOHaBVjkJ1fWMW7VIhChcb5ShFwH7QnJB5dEHNS3zmyMQn1WNsPL2TEI9sDgKK+r
	 1fOncIzLxeAIP8Yn2jg+9co1G0WIy7c5b3P6vDL65KIB3ATUD5V0FrbrujLQSiqCV4iQp
	 Z5EhRxTWEdtJOeHsyIANSiEOg4KCaC94oiDIRXV6gNjEgDSLexefCJlnakbKC7rNBLx0O
	 kPsRCzvST3i6tCFZAeRyrcZjrvuxlRND9YcOVFkzRPZx/jvGSkbVOWFegt8IJqkGrdeV2
	 0TUtmKwsprYx7hIiOeITPGzF1iBfB0O3CYdOk8BBLn45iqwBKh0dO2+v1Kg/nmj0bcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
	b=hAzv9x7JiHbGZvh6DIfRHOWvRP3YwP8J1UicWbxJp+kfOOWExxPcUpHFb6cQw3qy4O9S
	 zS3iybYQCcm81+AUPCQvculew3lJVP/F4eWlZtCaDl0RaBKAWC8rsUi13N9452LYyUYq0
	 aXDHDAiZ/enNssEmmNBjFfFNevMOJrmFBCq4Pnjtpp/Sb9Ov2lAtu8z5YiVZMRiV0n9dH
	 FaPJ2qomRXsIm+vaHR7Y64X0wNF0b5uyHBZmNRXa38keLKIHnXk2OMiSOW0hJkg6e741n
	 /Mx2YJJU1XiaF7rzVK/d2M7+8PCC+RVVvfaN81ZEyUD+rvMsjFk1UvlhQuwGlJUMVGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ubeZ0yDb;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1A5606A31F
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 06:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ubeZ0yDb
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so2088486c88.0
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 22:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401488; x=1798006288; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
        b=ubeZ0yDbjXNmR5JIklqaoIhI3sLFK/jsyOPxXpHU5WUzhRwnIUjd8tR6mKPglYdnX4
         90PsjLiuDcctFiAFIWUfxZteRzsP1Fo28DXkc8Ry3DDXTdqgxYFIx0fRDOdCAppz6th8
         eNEkW7nY58ti3bK+QWMActcdlz21Nztm3Ja3uf0CeJgLEXIzSCekr7m4e9qa90gDpTJS
         yMubnAAAZU5yEjqt+yiwDJpO+T+WgYWKm/Iey84/lIWjruGQvwb8Wd3M8eyGAymr59TA
         0S5tfaHi1iqCgb3Jutm1oQpUZGXjwuntmBkVDTZoAUsWTTDT1Oo2gOol109+xAjgs5vn
         hQaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401488; x=1798006288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
        b=oLrud7Lfqp8xyb4mp7RalMoTDh2EkxCuw8NqEE4hxGNebDoJjxMvn0uglPR1gAIzOa
         nvZQW/HkZlHAuPZNoV/uFOgTCMPGlqPGkzQZpHS0Ck5PVi6ewvQTkqaPrglicFzISCqb
         95BABfw2eunSjehZ0gSDh9YboUVlQPE9cMvbFPzUdqJ3SK+rryTLRmT8YAj8g8Arao+a
         QvJi7k0fIQQIyfOf4I7OFUoyNQuomEum3jdfUUn+Zu80vQwu9c4HZovRQXW4KBc+8ZZJ
         hxNv0ggLLrpr4FqhDVKhl5N12Q2dNSURmLaFTjk+cLATT+4vu4Biqkx634HjS6pjf3eu
         31kg==
X-Forwarded-Encrypted: i=1; AL+hErEATRlq0JwAalgnRgKTXUyTurbsD8IotDc94uQxehp8JDRm4Sk6GHa7XgaK7teRPxZ1VqWUPCBW70eTjrVrlw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEphi7HT0sa8cK0nCaibeoNmZXdSD/HYVzY8odpAp477ltW2HXN
	8maTucdVKYLks4X4aBLpq2WN++quG3xVY1qFuMQhiW2WTkn+PcyY6R9v
X-Gm-Gg: AZFdTZd1cE10cTE5wvsa5cgr3P8tcOxCd/skGgTLNdyFFBLpUtRY3slxJt1kEmxsNEr
	LotKxpgLQTFEM55Bo+lgRivLMrurdiC7n87k7kPqD3GMfVo/r6wLI+nHbF9YASrGs43yGDcU50b
	PEDLXW8HbnfpgnziPxVeCb8BkK+8mWB3m4laJwnvdekaELQUpqZHE9nOBs+yE0NohZsSq+FOMNG
	5yueoXslsi6F2rK2YXQC4nSr+h0iy5FB5uaLcJeZCHSiMRgyNEWoSxQ9of/vtimbbZKiS6nQWBZ
	MHZS29mdZe056CywPqpg6KhfQoEOje+Zx1/DvyttpRM/rID8hpHMxCfbuKaY62neMhdihUqTlx+
	JvIJy4Vai4TsrhqRFMgCUt8VZulmRSmIvQIs54TSKZIElSvaWc0zc/9CfhPlZ3XVieV9guafeXx
	TmOfZoQFKzMFMYpM63f2WpCINoRYsQ+G68gZnpg49TeHreynCMZ4q9IcVwargcj4KFpnE2H+BPd
	IBbJClu0dpf10agxHNQ3++BsGzlvkRyeNx2+qr8+obdvd5xbjUe2Dcjwf/JNC2Nr3t1nR+SDLAj
	6bcxZsPFIR9JoEDPQ/WXgLvLPz0AaK54Hcfm180NLQk5aYYo7l/1VnMVEwCGQQok2C4kOrskR1l
	15TPxeQ==
X-Received: by 2002:a05:7022:295:10b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1b8eee7be5emr1107636c88.32.1797401487735;
        Tue, 15 Dec 2026 22:11:27 -0800 (PST)
Received: from Nidara (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8669802c88.9.2026.12.15.22.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:27 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	mkp@kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] vhost-scsi: reject misaligned T10 PI segments
Date: Wed, 16 Dec 2026 03:11:02 -0300
Message-ID: <20261216061103.2950294-2-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216061103.2950294-1-paulnejaoff@gmail.com>
References: <20261216061103.2950294-1-paulnejaoff@gmail.com>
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

With VIRTIO_SCSI_F_T10_PI negotiated, the guest supplies the PI buffer
and vhost_scsi_map_to_sgl() maps it into the protection scatterlist as
is. The alignment check there only covers data segments.

sbc_dif_generate() and sbc_dif_verify() walk that scatterlist in tuples
of 8 bytes and assume each entry holds whole tuples, and the block layer
integrity code does not handle a PI payload that ends in the middle of a
tuple. A guest can pass a PI segment whose offset or length is not a
multiple of 8 and make the host read or write past the end of a
scatterlist entry, or spin forever in the block layer if the LUN sits on
a disk with PI support.

Reject PI segments whose offset or length is not a multiple of the tuple
size. Valid PI, made of whole tuples at aligned addresses, is not
affected.

Found with the help of an LLM. Reproduced, and the fix tested, under
QEMU/KVM with KASAN. Details are in the cover letter.

Fixes: 95e7c4341b8e ("vhost/scsi: Enable T10 PI IOV -> SGL memory mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Paulneja <paulnejaoff@gmail.com>
---
Note for stable: before 7.4, the error label in vhost_scsi_map_to_sgl()
is named revert_iter_get_pages, so a backport needs only that rename.
Tested that way on 7.3.8. On 6.12.y the hunk also needs its context
adjusted by hand.

 drivers/vhost/scsi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a..9c756a6ea 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -28,6 +28,7 @@
 #include <linux/blk_types.h>
 #include <linux/bio.h>
 #include <linux/unaligned.h>
+#include <linux/t10-pi.h>
 #include <scsi/scsi_common.h>
 #include <scsi/scsi_proto.h>
 #include <target/target_core_base.h>
@@ -876,6 +877,13 @@ vhost_scsi_map_to_sgl(struct vhost_scsi_cmd *cmd,
 
 	while (bytes) {
 		n = min_t(unsigned int, PAGE_SIZE - offset, bytes);
+		/*
+		 * sbc_dif_generate()/sbc_dif_verify() expect every PI entry to
+		 * hold whole 8-byte tuples, so reject segments that split one.
+		 */
+		if (is_prot &&
+		    ((offset | n) & (sizeof(struct t10_pi_tuple) - 1)))
+			goto revert_iter_extract_pages;
 		/*
 		 * The block layer requires bios/requests to be a multiple of
 		 * 512 bytes, but Windows can send us vecs that are misaligned.
