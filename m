Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232287;
	b=z2aCFHTGKPZVIt3O5+/uhmM/5q8ysAHBsYmqvIHCcEO0G9KkOMTqbgYyjOxkMazjVkFl
	 Qhnf+QR7U2mpG4fT1ysaaBubRl78h05JR+RthgtzTykiRJd51qpfrPGIu8QqnW7UPlKpj
	 zUD44YSHMI3LctakvJ26mlu0HKIYrGScGtfAmNdvNc/1p7Qs0qgGiBHpNPmg3X5ImiS8C
	 H6c6Pdb9smDXFdAdUngQM4YlHqLUlYuTijHVLwtNgjNTeQFd9LVg7Q+ZVWPJE/adB0cCM
	 zUrNJIkdJudEkbMo3+0XKt8XBo2tFfz+NOjvZfVVvOces6Z+u235YO+UWofSCU4XtCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YkaInh53hULRj5E819F8vqupIOAnZSqShqrHwn+pFIg=;
	b=bn6e6rBw5TEZzt2teOhrLCJS9Io5ECAW2jEVMKzPulPaPaBkw765sPMOKga+Ec3LUgnT
	 lqxHDleMNIpwcixEOm+NAJn8/vDgkeEbFUzaNscJD7H2F+lv/xzilfqJNP5GC4IenAy8F
	 wRxM6H+AfesUpTHdwQeWMulJLkYUb2BvPfZnZ8CVycCvxDut+R2YMmCkRE/Bpo+w8+ZJ9
	 snetTqmTwv2IZF7KCU4NYfFBAmySlkjhgV4APVmNxLgifoRPz3x57HScKQMH/YaOgM1Ug
	 TJOF8sRDxhmQufK5pROtoOJETOPF4UEb7ULS1HT84Yg2OUuxgNnSYsT976ZIO+0bJaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SGUEuQXt;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D26A606A32C
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D26A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SGUEuQXt
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so1886723a91.3
        for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 23:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232286; x=1797837086; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkaInh53hULRj5E819F8vqupIOAnZSqShqrHwn+pFIg=;
        b=SGUEuQXtoKYURzVpSBryZR93zH/krTTv+8bQvF3b/diusg6ib7dLGBSIUfyCoWNuwX
         v1ycCx2mHT+IHoZ2cyO55p4lhTft7QfNy1jOdYxuL6i+ZcQu1yjAfmKcSF/d5bldfKA+
         EyVzx8/IswYSOGNstz51StC15ZhVzWX+C1KDbVwPlO0B7zaAmmMa2FAUQbBLEUI3kvNt
         e3+F+spi651xuKGNQBs3UV6jTr/xcvM67EG00Qg6YXXYradyceZnBI11sdQpmDbxtybw
         j9yMwKMZ/IV2dOn9LsoBlShxd6qdn4JZRRdMEoEfNWJwAkW+onn8Lp2/OvFi6gQbzYow
         R3oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232286; x=1797837086;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YkaInh53hULRj5E819F8vqupIOAnZSqShqrHwn+pFIg=;
        b=Wbs60OmzdBHAWGN9bxW0Ek9yn2B3CW+cz1hfAEnCx23n1+AmKq+COgO7bSa1EXp5q0
         Z6pWwyolLkgtK5NX0AY0yfjeUdJafJ+Gp2DHMTuhiUJhzgMRzJjK+AiM+1H/XbvyBTL9
         zmwjloHCnMadYuhVHsu3kdQck1tcDabph+yE8UKbkcQHyBW58xkfHQYlv7ajxnIb22XJ
         m+71VQczIDEn0h7M+tOBz4wj6q9KJqwElto4W4ajgZ2lTz8T7IHXCQkZk84aXeLYQ9i7
         oIwLq5FbtFrtdKe2kkRhctKGUzW4n4LGsi1yV6DtyqgUX5b7W7vtvlsQ+TG39fwm6hMc
         jaRQ==
X-Forwarded-Encrypted: i=1; AL+hErHkCblZoTTLj/KRA0S9WffxKnxBRIJMFP+INhuDGPvioe5kpWO65+d7Do9pC9QwJkk9x7UQvw0Cd/OtYRInsw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFbcbOT+rV/0xW18dEkrKAw7LrandggMCcueWnt/S4GO+BYP2TN
	ewnMFgj71wuGW37f7K3Wsbeoxd8C68BuJMzJuAKCNwJfA02SPM8fpPdIGBLFIvNL
X-Gm-Gg: AZFdTZfFvj8EPmCL+A2zhRknLdTTWBEqVtG7qy8U/+9OZEMcM/RIxpOqwvqT9QBgSH6
	rI1EhkQXgUC7AOA3J0GcqXsz+Ts608Z47E9OUkX4//7UMezbk4iyN21lcMpR22G3XP53EolXR6P
	Poim0Y5OjuaywiOX3100CSoO1doWYHNqba7o15kX8mw7z0nyUIYy7M52ElFffB23g9eRgbf4Zge
	zOKv7xpjMgQWxU1G94EK3PdeFrmCQ/88YjXU9wWtojtJncCHBxwuX5PPI14/+mB4/bu1I2qRIMC
	PioMAF150DCfnIri7fFkfWEt+4uEwJUGZeML3jZHI41ZPH0HLQ6ole8M2seJHael+VdBHY5owQh
	wPEoluO5s/uHv7VXPcgRM/cdklEwc7YA1WW8pHG8naPEvnf21y5pLiuvUFvXO7BdImdhMVP5oUj
	wLFNSwngl9C12ix+AS3yhsfZybKNefIdTHGTea18XKkhfl6/BX/fVVpEge29aXXxR5YmpcwJwMI
	jqJbeH2BPod5SmIVJJ/PM9caoaZv0Fh255m46KwuRXDA6oy5XvWUKTF8slncxiH4bM2LdUREWkE
	BUta7uxXvfdilOSRuG/tSZtG6Q==
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b8ea002959mr3892757a91.29.1797232285620;
        Sun, 13 Dec 2026 23:11:25 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm15653582a91.1.2026.12.13.23.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:11:25 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: reject data lengths exceeding U32_MAX
Date: Mon, 14 Dec 2026 07:10:40 +0000
Message-ID: <20261214071041.14946-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

vhost_scsi_get_desc() sums buffer lengths with iov_length() into size_t
fields. vhost_scsi_handle_vq() subtracts the header size and stores the
payload length in u32 exp_data_len.

On a 64-bit host, a 4G DMA_FROM_DEVICE payload makes exp_data_len wrap
to zero. iov_iter_init() then limits in_iter to vc.rsp_size, and
advancing past the response header leaves an empty data iterator.
This reaches sg_alloc_table_chained() with nents == 0 and triggers
BUG_ON(!nents) while vq->mutex is held.

Compute payload lengths in size_t and reject values above U32_MAX in
both DMA_TO_DEVICE and DMA_FROM_DEVICE before assigning exp_data_len.

At the BUG_ON site, nents was 0. The observed stack was:

  sg_alloc_table_chained+0xae/0xe7
  vhost_scsi_handle_vq+0xf97/0x1857 [vhost_scsi]

Fixes: 09b13fa8c1a1 ("vhost/scsi: Add ANY_LAYOUT support in vhost_scsi_handle_vq")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..99246a4d1239 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1372,6 +1372,7 @@ vhost_scsi_handle_vq(struct vhost_scsi *vs, struct vhost_virtqueue *vq)
 	struct iov_iter in_iter, prot_iter, data_iter;
 	u64 tag;
 	u32 exp_data_len, data_direction;
+	size_t data_len;
 	int ret, prot_bytes, c = 0;
 	u16 lun;
 	u8 task_attr;
@@ -1451,12 +1452,24 @@ vhost_scsi_handle_vq(struct vhost_scsi *vs, struct vhost_virtqueue *vq)
 		prot_bytes = 0;
 
 		if (vc.out_size > vc.req_size) {
+			data_len = vc.out_size - vc.req_size;
+			if (unlikely(data_len > U32_MAX)) {
+				vq_err(vq, "Data length %zu exceeds U32_MAX\n",
+				       data_len);
+				goto err;
+			}
 			data_direction = DMA_TO_DEVICE;
-			exp_data_len = vc.out_size - vc.req_size;
+			exp_data_len = data_len;
 			data_iter = vc.out_iter;
 		} else if (vc.in_size > vc.rsp_size) {
+			data_len = vc.in_size - vc.rsp_size;
+			if (unlikely(data_len > U32_MAX)) {
+				vq_err(vq, "Data length %zu exceeds U32_MAX\n",
+				       data_len);
+				goto err;
+			}
 			data_direction = DMA_FROM_DEVICE;
-			exp_data_len = vc.in_size - vc.rsp_size;
+			exp_data_len = data_len;
 
 			iov_iter_init(&in_iter, ITER_DEST, &vq->iov[vc.out], vc.in,
 				      vc.rsp_size + exp_data_len);
-- 
2.34.1
