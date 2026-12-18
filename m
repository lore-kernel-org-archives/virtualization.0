Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638341;
	b=UnfjJSt+JqA2l/dl7ap8i8BCgy7Y/SW+Pr8cuu4G4KZIPmS8yDHmh56IHG+wN88oGWo2
	 yk724XWx6CWTSPTX/fJ45fsGTnGaPj8cqTV+qKdIlMmjb5vSsYHFY27PkN9+UC2AiSqdA
	 xkxJ+bSoCRlTtsrQWGmTLwrtTFxep4RBIYEZSWRbDg0JGOhMszpz1Fe6Yxj5jYTNYXEPK
	 ciXbSKbz4MmD7KrzVrX9gyQH3v6fFNo3E6rl3mSkis+UIIe9ugxKyop772ISr8WIhiRgE
	 CmupRmUU1bf/wLpje8JHoE5fRR5jfNghMQeBySlSSrGfujuYn5bNU/8pP535NwR/FMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/jX3vxHMe9KN53RugfWHsvoM7OHYAF3nkYc3NmYY300=;
	b=Hg/eB7FR75wR4E6qRLReSJXE3nRyFbe6mkBNFjfgxkz06nkZ2xsm/t/ZlZTgxBFRBdwt
	 iiBNDUbRH+BvS5JanI5myXYe29fB0xzTFR3ZUOK/PBGhaFq4ca8ioBeoiqBGnn0pK5gGz
	 mJZng8u5N0Maik//4/CihFj3Fe+b2+DemG8mB7yGNzCfLEh34ZY7X8yYvxGgIUdYL9sxe
	 lrJayepHwrmhz2+BnGzTjzOYDBMevztGNkLFiXktMSXxO7t5fB8OJbqvWCiLGI4aZLTEA
	 vSoGda9qqLJkeDu/YrgHTP+xG9MtGr/BHwLnrMauat2rEEMhZuWENAe++5P1X0F4kcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4hr7rwM;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157E5606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 23:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 157E5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4hr7rwM
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso1447748f8f.0
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 15:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638338; x=1798243138; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/jX3vxHMe9KN53RugfWHsvoM7OHYAF3nkYc3NmYY300=;
        b=L4hr7rwMPpowvASQB7y41niCh8ZLbxFvRMwhmXdyEBU5OedsZ4JiZObMHa/htQ3mbq
         /yKGtI2VFto/F0Po60m39JRoKtcOeeAT4qcU9uH9Qu/nuREg9WISm8cMDnY5kTR0bNnN
         tvy3Zw8WjCApR8j4NEB3QXJVWTYPd7FeNXmkIKb0mJV3tlAcJeo0ciBL1JegTqmjyLDV
         AvbrpI8AeUrfZtJuQkYNExF7kk5N6tfjaYGicHgFxLPHIIl3uK0eTME53vT+lT2vG7e5
         IkwsYo+9xxe+fOqzzZI61/ThM2Su+TUZEtx0LGT3TuGlOm8TUL7C6unBl9elXE3fJPpb
         RV6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638338; x=1798243138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/jX3vxHMe9KN53RugfWHsvoM7OHYAF3nkYc3NmYY300=;
        b=No7Pe1Xzw5TrPxoZTdvTqmEVzZXXvvgkPPuGXMQDckgiosEjFlTYPd3Rrwn4g50F7h
         ShUzj3hGou5DghUXJOqGXpme9kYlAfo3yGG2DLcGx5GMbf3ThJSJOismZxu4IPCRLNA8
         yhenVd31qE7cGPAc3MvpziKJ9NNu+DMM1pskF2dxbRw+HT29lpl5kiJno37seZhkB/QC
         RiAVNYD8Zrj8MB3JTqza0jauRWJ6LKvn8knqYviQOGHfih96VOMO5oDgGlgzHPVU4uSh
         IcZehwekn9vE4IFtIP4iflzN9ghFpbHPvV3HFN1AIq5rjLYGBn4wNFeBhrUjNzycvDQi
         gwAw==
X-Forwarded-Encrypted: i=1; AL+hErGINw9LmdCkm8tgSNlwrSPO/1VL8Ar/PFN8pifNilX9OSlsstaOcxrG7rZUWCXpQ4jRzRsCzm4cOFSO3W185g==@lists.linux.dev
X-Gm-Message-State: AB4q+uG7FBzBpf77m2piytFSqsTeb3haIcGdaAlxtqHHVLS/Nl9IqI3Z
	H4juYibp2BGRgVpkmHK1PrR7T+uldDppj+Cke6O5hy7pQk5yzCqlk4Q6
X-Gm-Gg: AZFdTZeNkt/YZfHjDMNBMF90a4HHNjsbjrJbWnhbl6JN78yCjuAJsyKIOuo41lQwNNg
	fFrh1fxB4a9Cr8frj5jEBi2/mXDmxEbYqxq7VAgqIPG+PZ79UpzlaDaweR2nYxve94l4bc/aY94
	nSF7A/Y0ziHUNCE1jFwiZhUfuoerYZFsINfAP5HZhY+S60DSz2kGwNwgcUlEA0D2zpgijC8mhCd
	/sZanCAydizmRi36Ck7xqhO/HFn8HNqBOi5jIBysbkq1HibdE5aCNpVaBivPB24oRc3tu0Xh69l
	L9eCntJvlf2R25Fp/TAzzCDlUKuH56cmiqr60nwWaFc5f9g3SgeEnZzrWwGYEQCQecRIFJVsyDq
	9DtIWdjOzwZiLHl7cWgsj4YT9Un+a7LCMkNnZWx/w4ZfaFriojBl9VHXxAdBPuMNyu9Tev7hze5
	Q89hfn7ac8lswXBM1ufN7T/9mBW26I2S5UrW38ZrkDt8N+8l+FxaZp6xziqkc4M/S8ORLMRPjWF
	EC6I2Jy/tRIUgxviKWgCcFTylHSDsDGnvonKKRUApvRxReuZADSIGVejpnV4coDnvk/TxutT3f1
	1+etybuLpt6dPaSG5F+Nvu4tbIrYdIPcwchRybY5b8kp0XwceYZ0xNrCJxfVDWGKFCd8Tpp8zlm
	1QqzrWgyGTQ==
X-Received: by 2002:a05:6000:18a6:b0:4ed:218d:1ed1 with SMTP id ffacd0b85a97d-4ed218d2119mr9329715f8f.11.1797638338384;
        Fri, 18 Dec 2026 15:58:58 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc78fd833sm10591836f8f.28.2026.12.18.15.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:58:57 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Amit Shah <amit@kernel.org>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] virtio_console: Put device on failure
Date: Sat, 19 Dec 2026 01:58:49 +0200
Message-ID: <20261218235850.598921-1-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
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

If dma_alloc_coherent() fails, the buffer is freed but not the
reference which is acquired before calling dma_alloc_coherent().
Fix by calling put_device in the error path.

Fixes: 1b6370463e88 ("virtio_console: Add support for remoteproc serial")
Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
Changes in v2:
- Add Fixes tag
- Cc Michael S. Tsirkin, as this may go through the virtio tree
- Rebase on next-20261218
- Link to v1: https://lore.kernel.org/all/awbGObIpMjR21JSC@michalis-linux/

 drivers/char/virtio_console.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index d81d18feaf7c..605fb9393928 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -451,18 +451,22 @@ static struct port_buffer *alloc_buf(struct virtio_device *vdev, size_t buf_size
 		/* Increase device refcnt to avoid freeing it */
 		get_device(buf->dev);
 		buf->buf = dma_alloc_coherent(buf->dev, buf_size, &buf->dma, gfp);
+		if (!buf->buf)
+			goto free_buf_and_put_dev;
 	} else {
 		buf->dev = NULL;
 		buf->buf = kmalloc(buf_size, gfp);
+		if (!buf->buf)
+			goto free_buf;
 	}
 
-	if (!buf->buf)
-		goto free_buf;
 	buf->len = 0;
 	buf->offset = 0;
 	buf->size = buf_size;
 	return buf;
 
+free_buf_and_put_dev:
+	put_device(buf->dev);
 free_buf:
 	kfree(buf);
 fail:

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0

