Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832819;
	b=TpZIMLsz40dXKqy3sQBDLcozqsGpeu49UN19uRuXOoxmjRMJKP07UlAoNNkoy6T/HyRs
	 7p1P39UEY6rIqpNOJpuEaxJ6Iru9VrAgrcvoUcxN74M3lwGIypi5Y4XRKMHgbXyWhZtcL
	 VEKs0bkrPS019v2FQhRxRaTkjmckYxebei+uugDwX9Vx2pAse60dy6Y2gP0SGv4twOAQ3
	 lW9nIyUgZIvSbjTNpV2KpSnkpgGfwSdTqEzBDGlcEXPaJbhDQMI0dlf0az1FBoB4WO0Ug
	 ztL401l2v3Tu6cvDY+dy16mfUSY4exci5OIMz8KsFwDBhE64ud5C6frBowq1eI8XzpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sufRtX2G0BntZBvret6GGSSZuDElGkaDnIgJ0+eaOpw=;
	b=re/cgFDOwZnUKDffNcjuYsxAvH6oMH3eiipTY6Vq4DmwWsqgw2wLTYv1YRPXYodWE0OD
	 YgYwmvd+ldHIvlJ09RiQSbBqCNdewblLZTtuH/IYXgH4sBQbrH6H4ugHiwyLBmRY80liv
	 deTiNKhEuzqH44G6fRm3/Qh6VZRWpXftko7s5nf6i6p/qyQQC+p3MLuPEz4jThw76D+gw
	 s4pLIBpcMnhqlTdiHAI+QyapFGqaMYA3T/UYEQQiozVjDYkw6kBakEXtW68Nza2gbM6Hz
	 r+kZox5aEeJjqr6uDvNNcve1jt6pFn+SBpFauWZs3wzx7Tiw8E5YVam8gftKExlpRmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7LylFe4;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE560606A68A
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 19:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE560606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7LylFe4
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c29300ebadso72771731fa.3
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 11:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832817; x=1799437617; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sufRtX2G0BntZBvret6GGSSZuDElGkaDnIgJ0+eaOpw=;
        b=h7LylFe4VrAzeF6Oyt3MWfD9CcuNKVN6Fm8uqsJj0SG3DmxM36lZXsHBomvdOlWBiH
         iPDL6gKXRr6JBWtp+nAu9AJKUbWsFiuIkt8YmZGZs3fGap43t2h45htpUZ8yOR32HYdE
         4Thk540GOz3xnAUyd6ctnD0lPXAGOF8ah+/Ky0WpC20p5OXUTmq6lu89JLeCTCydVDMR
         DcDSu+Q44HytXljscADAGSt8idEhDxDfqOH3nk+RWZ6d5nPW7ljPMhUJjmnmX+uWmuN2
         cKUca+W3kycdnge/+hifFz4Rrsjz4i2BBx7h1fffJaw8Jzxu5iVw/BZ/cBO62Nz4X47F
         BsZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832817; x=1799437617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sufRtX2G0BntZBvret6GGSSZuDElGkaDnIgJ0+eaOpw=;
        b=1v3qCS/FnxMXLWECVdh62oW8EiEsveVYknGQCsqrE9/HFupOOAAYAukz/10mKIXmuY
         0gaQM6RrbX19bmqKa5V/tsoewBBryLRZjVzzz3obqT4TUNm2O9HYoySavgKRewy4JvEI
         q+eun8GU4TeIpW91pnEyo8ekVwBmjkdL7rUzOF0soEof8shXEK59hdSwHmnc2qZ7EByQ
         PVMnp5rsRH6lQ/PffxELcTSV8s1JD4msf98AdXFfca3zHDFAJSP5uFO3DPKeeLHIHZ3S
         /DteoahdvDdyBbzE3lIN1aZiWoCp30pAQLncQbLOBTQJLhwuATxGaDkhdY2mgAAL6LAQ
         4jFA==
X-Forwarded-Encrypted: i=1; AL+hErE0vj3fdWdXTdtOWXBq0mv9RUcBdNb4/1lkuMAzLXqLrQl7dZj5HIMXSrWYvzDfc4PpvaOdrgWBGscDbQSyMQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF/Pbs5cEnNUmflracLap1hPYiYyIsIWfe7iMx7Uq/yn8qKiJHb
	M/yqVxXICnA6syI30HoL5P17XNvjkV3nfOe8nzo+3aSQegp188DYnCW9ax3vvbf0
X-Gm-Gg: AZFdTZfwkfsZqjL2umUuRYpG0RA79O6A8b5SmsVmH0WOEgHD5ZirV8iAWrjxUrAAMlv
	isQY+2ry/O+uCbHD109triItqgI5Aps2TOEAsjlnrANpaxnQ3cgbkr1XuPmdUuderVmQ85vPQeA
	DjeaXCp4OrsIn1LEyRXNdUBojkqqRzA2sZXMpnTlUb/OMRx4YWO/5pYFpKbESz7Bda61om5E5aC
	MoqC0lwvGCS+FTDIOho3fCnAUH7TsZeVBtsi6FkgO+Utok1tqCS5FAzsW/gBMDVpPlMICaQGaks
	EfGbEQ23Zhuk4KTNMuYZc1eI5Yu7J2HRUa71g3mNpAu1vha3e0IAXQZEKCpZjICUzuRXHwatKAU
	pGL+1eVMXGI7eJIKJer5Vxk1OvHnFqj6T4Zk7Ve/gYGhf8KUbi7XuyfDcZOHA3g9njUOqQi8dqA
	uk6SB2ZCxNBHrvPsIMDBVdycTiuVvXkgn3MkQHbU4OTH96cd/7YdeOzdTkUAyDQOKGWDfuLK4bw
	FQi40tQQ1GDGY/lckVHFMt5UOk9SKFrWcRnRS0CsLjKDLlACrk+2b7WeVASjhWn54F5vkRL0q6u
	xSrk0KPonQzcxOhri7abiMKlm7MbwWbBw/lD67/33U293CY7ePq1Kp5NEku1HP0L920zPpHFqqs
	pJ8EKp/X3KciE2CPGVTuWXyiZ/IsASqoyC8wC/DPM6RbHjwasVnDmQLvuWFGziJmmUzo=
X-Received: by 2002:a05:6512:12c5:b0:5c5:c6f5:b603 with SMTP id 2adb3069b0e04-5c5c704fd24mr6180501e87.21.1798832816717;
        Fri, 01 Jan 2027 11:46:56 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:56 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 3/8] tun: prepare for xdp descriptors in the ring
Date: Fri,  1 Jan 2027 21:45:33 +0200
Message-ID: <20270101194538.934666-4-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

Right now tun supports 2 types of pointers in it's ptr_ring - xdp frames
and regular SKB pointers. This commit introduces the 3rd type -
xdp descriptor.

Introduce TUN_XDP_DESC_FLAG and the xdp_frame equivalent helpers for
xdp_desc.

Add struct that holds xdp_desc together with tfile that owns the queue
where this descriptor is located. This is needed for tun_ptr_free()
function to be able to return the descriptor. xdp_desc branch in
tun_ptr_free() is introduced in a later patch.

Update tun_put_user_xdp() to take data pointer and the size of data
instead of the xdp_frame for reuse on xdp_desc's. Update peek helpers
in tun and vhost to support the new pointer type.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
 drivers/net/tun.c      | 11 +++++++----
 drivers/vhost/net.c    |  5 ++++-
 include/linux/if_tun.h | 40 +++++++++++++++++++++++++++++++++++++++-
 3 files changed, 50 insertions(+), 6 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index a177a35eeb49..304adb21c6ca 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -2168,11 +2168,10 @@ static ssize_t tun_chr_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 static ssize_t tun_put_user_xdp(struct tun_struct *tun,
 				struct tun_file *tfile,
-				struct xdp_frame *xdp_frame,
+				void *data, size_t size,
 				struct iov_iter *iter)
 {
 	int vnet_hdr_sz = 0;
-	size_t size = xdp_frame->len;
 	ssize_t ret;
 
 	if (tun->flags & IFF_VNET_HDR) {
@@ -2184,7 +2183,7 @@ static ssize_t tun_put_user_xdp(struct tun_struct *tun,
 			return ret;
 	}
 
-	ret = copy_to_iter(xdp_frame->data, size, iter) + vnet_hdr_sz;
+	ret = copy_to_iter(data, size, iter) + vnet_hdr_sz;
 
 	preempt_disable();
 	dev_sw_netstats_tx_add(tun->dev, 1, ret);
@@ -2389,7 +2388,7 @@ static ssize_t tun_do_read(struct tun_struct *tun, struct tun_file *tfile,
 	if (tun_is_xdp_frame(ptr)) {
 		struct xdp_frame *xdpf = tun_ptr_to_xdp(ptr);
 
-		ret = tun_put_user_xdp(tun, tfile, xdpf, to);
+		ret = tun_put_user_xdp(tun, tfile, xdpf->data, xdpf->len, to);
 		xdp_return_frame(xdpf);
 	} else {
 		struct sk_buff *skb = ptr;
@@ -2850,6 +2849,10 @@ static int tun_ptr_peek_len(void *ptr)
 			struct xdp_frame *xdpf = tun_ptr_to_xdp(ptr);
 
 			return xdpf->len;
+		} else if (tun_is_xdp_desc(ptr)) {
+			struct tun_xdp_desc *entry = tun_ptr_to_xdp_desc(ptr);
+
+			return entry->desc.len;
 		}
 		return __skb_array_len_with_tag(ptr);
 	} else {
diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f76..b8e2ef4661f4 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -212,8 +212,11 @@ static int vhost_net_buf_peek_len(void *ptr)
 		struct xdp_frame *xdpf = tun_ptr_to_xdp(ptr);
 
 		return xdpf->len;
-	}
+	} else if (tun_is_xdp_desc(ptr)) {
+		struct tun_xdp_desc *entry = tun_ptr_to_xdp_desc(ptr);
 
+		return entry->desc.len;
+	}
 	return __skb_array_len_with_tag(ptr);
 }
 
diff --git a/include/linux/if_tun.h b/include/linux/if_tun.h
index eeb9ed3c5a23..d11345e0b431 100644
--- a/include/linux/if_tun.h
+++ b/include/linux/if_tun.h
@@ -7,9 +7,16 @@
 #define __IF_TUN_H
 
 #include <uapi/linux/if_tun.h>
+#include <uapi/linux/if_xdp.h>
 #include <uapi/linux/virtio_net.h>
 
-#define TUN_XDP_FLAG 0x1UL
+#define TUN_XDP_FLAG      0x1UL
+#define TUN_XDP_DESC_FLAG 0x2UL
+
+struct tun_xdp_desc {
+	struct tun_file *tfile;
+	struct xdp_desc desc;
+};
 
 #define TUN_MSG_UBUF 1
 #define TUN_MSG_PTR  2
@@ -30,16 +37,31 @@ static inline bool tun_is_xdp_frame(void *ptr)
 	return (unsigned long)ptr & TUN_XDP_FLAG;
 }
 
+static inline bool tun_is_xdp_desc(void *ptr)
+{
+	return (unsigned long)ptr & TUN_XDP_DESC_FLAG;
+}
+
 static inline void *tun_xdp_to_ptr(struct xdp_frame *xdp)
 {
 	return (void *)((unsigned long)xdp | TUN_XDP_FLAG);
 }
 
+static inline void *tun_xdp_desc_to_ptr(struct tun_xdp_desc *desc)
+{
+	return (void *)((unsigned long)desc | TUN_XDP_DESC_FLAG);
+}
+
 static inline struct xdp_frame *tun_ptr_to_xdp(void *ptr)
 {
 	return (void *)((unsigned long)ptr & ~TUN_XDP_FLAG);
 }
 
+static inline struct tun_xdp_desc *tun_ptr_to_xdp_desc(void *ptr)
+{
+	return (void *)((unsigned long)ptr & ~TUN_XDP_DESC_FLAG);
+}
+
 void tun_ptr_free(void *ptr);
 #else
 #include <linux/err.h>
@@ -64,18 +86,34 @@ static inline bool tun_is_xdp_frame(void *ptr)
 	return false;
 }
 
+static inline bool tun_is_xdp_desc(void *ptr)
+{
+	return false;
+}
+
 static inline void *tun_xdp_to_ptr(struct xdp_frame *xdp)
 {
 	return NULL;
 }
 
+static inline void *tun_xdp_desc_to_ptr(struct tun_xdp_desc *desc)
+{
+	return NULL;
+}
+
 static inline struct xdp_frame *tun_ptr_to_xdp(void *ptr)
 {
 	return NULL;
 }
 
+static inline struct tun_xdp_desc *tun_ptr_to_xdp_desc(void *ptr)
+{
+	return NULL;
+}
+
 static inline void tun_ptr_free(void *ptr)
 {
 }
 #endif /* CONFIG_TUN */
 #endif /* __IF_TUN_H */
+
-- 
2.43.0

