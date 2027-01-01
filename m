Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832822;
	b=sB+WPLAbyvS9/M1XEyLf25ObniiIWhn3dj6rTNMqZcDUvV/1xnVJm8ZqrpjSm7xTaMNz
	 xwQ0IITTsRzBkmain2olCxz5hBWwqG/RU4In81a6txxEvrDImQ9KBZ6V9RXT6sNlaZZT0
	 TpqU2ZWecgdrJdvCvUazXj0fSbndzoJwXQ0V75ElF7UuvpkAxqjoLQbcYFrs8rxUCG+nT
	 7tylswuChizebqp68TiuLktRD85MD/TkrCiWlQUe4OHKmlA9dk+z33quJ/z3B2TlNq1Rm
	 Ziq9NAadB60WAupr15YNs0yqhbo6LNgIz5iLKroxs/h9Cb7EV9Ca0obFyps1Z4HSlqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n72ianYZSjlW8+ezJpICyCBNehqbgfgetzUBp3jAe64=;
	b=4EI1uaHJTpsgn0JdzQsGn4BUn1TOKLVBgYf8RCj4uX6x6CG59BTzVF6n6fXWGr0ATjdQ
	 +j5jOll+W+sMBUI7eA84ZWMw+XaEsgLJrQgCd4M6emZ2qe72H0EnNPZ2U7lte12rMKy3/
	 G70GJ+4g0OEf+7JcOLsOhhTSISxE78BFNQRZnItRmWw5TYqb4efz/NsQ+GDjhRi05UAVe
	 JjhzyzJpPi7wDiWgJKpReL4SwZTEswKyL1u3WlLWOlPYJ1UnUya7EMA4Pe3i+M4Rz+8+c
	 a6tJT9vKNHB5eHv434Q8PLlps8nehXEZaW7ofJWe3CLA3PD9fBrprRa0g35XJr8uc4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEaYyBWz;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AD9606A684
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 19:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45AD9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEaYyBWz
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c5cf002f67so4561570e87.3
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 11:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832820; x=1799437620; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n72ianYZSjlW8+ezJpICyCBNehqbgfgetzUBp3jAe64=;
        b=KEaYyBWzdToZmbKeb5e7ieJ3nPYWYaxTM22gZV0ki9tKUQxl4qnmYefJgXS2UtBLIH
         L/FJ0ezPYQ1Rr4RaWKo+RpgpHyIoZxxo6Cf7qdZzh2WgffRpV7MfKf2pzgLaMvCwKh54
         wQapVgohvTgRaB9PZnOPoqq6HVMeK5lbPeuYIU4yjdaaUNzNu0M+vjQbk2kbqjTImSs4
         m/30F/TRxid9PirTGd8CA29uY6EjRp/khTkluxn8HcrVztRp6XsI7rX1wzR7tS0m8S3U
         2IXrwsB3w3kyQ2F4DVglmqffoAAA0w6R6P24WZWv96TcCh5o7qY77pd97ZAfQaY6107m
         7Y7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832820; x=1799437620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n72ianYZSjlW8+ezJpICyCBNehqbgfgetzUBp3jAe64=;
        b=Z+mKnDSB5C/Zfy2+C/R7m2Fx8mTqyif6pEc84MpM+BU+Fx9SU9CjpyunQ9djbwYPze
         DhbZSFes63PlxhVErAFxZjOEXxBhfdcSB6iL6h/hKzo5Jg9QTm0gKjTkzIfwEXdzFQ8t
         EWEKNXGxHNLt91q5K6U+4mM8Jirxvvg8Bcu/a2Wgoa0o+cELPzlP6fCpUjEUBYEuOGVA
         3VBIZKATmu0+EJ4WFzdlJJXrx23naNuLcEwPdJlTzQtlsejnAZhJnDUGuc+5fL7ojWrX
         A8q0V+PSXT7MvSirb6K3BdB5E8hLuY7b6bEnBN3e6+mwWpdNJNq4kWwCO0ukg5T0n7yg
         iqtQ==
X-Forwarded-Encrypted: i=1; AL+hErGmUJla8hcnP586Isx7bc1dTgCWYgglW8c5b4leEPMa2GVtSnFOzTrhIn7e8TPCATmFAXwqEtr6fFpBaFqU1g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEsx15nEul2nSh3JYm7J/4f35iBB1h0CIppQvmcpAB8okRizgQL
	wNJx6QFGHaRsxIrHGOiE+PUVrihIY2rlK6RLnsf8GfoNOLb0ERHKlWSh
X-Gm-Gg: AZFdTZdw4Cr/slhI+zgqF44PiSZTBa6/lJOgHMOVj7Ycew4ulO4pFCimF6llAaBGVs6
	rewLzukwN9W5zgHTjPTko53q7i70RYZ4hXRVYiHmECtUm/eotHb0MB/5puPlCtdGDs2fTD9Y2mT
	GW9ny6EQeC96J1NSc0MQt19pDXQbY9+lZ5nJ7IK0KUh+1S0g4g6XOpCzg/tDp5BV+9+RvFF5qDy
	7URuGyMD/RgxDsOHiFwzUSnDfJTQQ1nU1E89yoTqHlEk1l9xLI7X8JtketnqkB8ZWFS0y/dO6D6
	xfKCkXIcE3JvtBHOBQT0s94666O7d22lbrLzRM4MsERMENh+Nr79pujgayfm+W/f8SA+nixE9nS
	gmd9kaGDW+OEzblnof6bGFvPVjrPLTVVTxotLOrojLZWg8QKlMBk4BDOsRxCDaWbZozKMTKS/3l
	4nYNF8sIT9CPrB49RVlv5a3l9whJW1inRsitcmgYurOUxR/b9tEoTEGqjAsYxBnMUTa/nxzuW2Y
	M3DQQIEDRN5n6aF07GwzenZM3EvBcZBcxfVS7NljIu34b7jCMJMkWt3n40vk4lgbRuLbSbcTMtP
	w2zEOTvYC/0X7hVO3IvLAhLOUr9pHY7EYNAcu9KhaxeA7acPp7+8iu/z5CSPd+SB8Sa2jrnu93/
	S6D9j9XFcj2fJAo9QwDLeOxlkK43T67gJ8V3EEviMwkBWMuocwfNvyWqghI2mEzVxwdo=
X-Received: by 2002:a05:6512:108d:b0:5c1:4a5d:6ae1 with SMTP id 2adb3069b0e04-5c5a3d020e3mr7474425e87.14.1798832820369;
        Fri, 01 Jan 2027 11:47:00 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:58 -0800 (PST)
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
Subject: [RFC PATCH net-next 4/8] tun: add XSK descriptor consumption and completion
Date: Fri,  1 Jan 2027 21:45:34 +0200
Message-ID: <20270101194538.934666-5-janislacis06@gmail.com>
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

Introduce tun_xsk_pool struct and xdp_desc processing functions.
tun_xsk_pool contains the pointer to xsk_buff_pool and necessary data
to manage its state.

tun_xsk_process_desc() takes data from XSK pool, copies it to reader's
iterator and marks it completed in tun_xsk_pool. tun_ptr_free() marks the
descriptor completed without processing it further - data in this
descriptor is dropped. Only when the whole batch is completed are the
descriptors marked finished via tun_xsk_finish_batch().

Optimization in tun_put_user_xdp() removes a redundant check in
copy_to_iter by using _copy_to_iter() as xsk core has already done the
necessary checks.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

I measured the same benchmark as in the cover letter when both paths used
copy_to_iter(), the results were substancialy worse:
+-------+------+------+-------+------+------+-------+------+------+-------+
|       |         64 B        |        512 B        |        1024 B       |
+-------+------+------+-------+------+------+-------+------+------+-------+
| batch | copy |  zc  | delta | copy |  zc  | delta | copy |  zc  | delta |
+-------+------+------+-------+------+------+-------+------+------+-------+
|     1 | 0.82 | 1.96 | +139% | 0.79 | 1.87 | +138% | 0.76 | 1.83 | +139% |
|     8 | 1.98 | 1.94 |   -2% | 1.88 | 1.85 |   -2% | 1.79 | 1.81 |   +1% |
|    16 | 2.09 | 1.85 |  -11% | 2.06 | 1.88 |   -9% | 1.92 | 1.83 |   -5% |
|    32 | 2.24 | 1.90 |  -15% | 2.14 | 1.87 |  -13% | 2.02 | 1.84 |   -9% |
|    64 | 2.17 | 1.75 |  -19% | 2.14 | 1.87 |  -12% | 2.01 | 1.83 |   -9% |
|   128 | 2.17 | 1.79 |  -17% | 2.15 | 1.86 |  -13% | 2.01 | 1.83 |   -9% |
|   256 | 2.18 | 1.86 |  -14% | 2.15 | 1.87 |  -13% | 2.01 | 1.81 |  -10% |
+-------+------+------+-------+------+------+-------+------+------+-------+

For experimental purposes, I made copy path use _copy_to_iter() instead,
the results were like this:
+-------+------+------+-------+------+------+-------+------+------+-------+
|       |         64 B        |        512 B        |        1024 B       |
+-------+------+------+-------+------+------+-------+------+------+-------+
| batch | copy |  zc  | delta | copy |  zc  | delta | copy |  zc  | delta |
+-------+------+------+-------+------+------+-------+------+------+-------+
|     1 | 0.83 | 3.05 | +268% | 0.79 | 2.95 | +272% | 0.77 | 2.85 | +272% |
|     8 | 2.11 | 3.04 |  +44% | 1.92 | 2.98 |  +55% | 1.77 | 2.89 |  +63% |
|    16 | 2.10 | 3.01 |  +44% | 2.07 | 2.98 |  +44% | 1.92 | 2.85 |  +49% |
|    32 | 2.21 | 2.96 |  +34% | 2.12 | 2.96 |  +40% | 2.01 | 2.85 |  +42% |
|    64 | 2.26 | 2.98 |  +32% | 2.13 | 2.94 |  +38% | 2.00 | 2.84 |  +42% |
|   128 | 2.25 | 2.98 |  +32% | 2.13 | 2.96 |  +39% | 2.01 | 2.84 |  +41% |
|   256 | 2.29 | 2.99 |  +30% | 2.12 | 2.96 |  +40% | 2.00 | 2.84 |  +42% |
+-------+------+------+-------+------+------+-------+------+------+-------+

Therefore, the _copy_to_iter() is needed here for performance benefit to
be reasonable on zerocopy path. At the same time, the performance
benefit is not only from the _copy_to_iter() change as can be seen in
the second table.
---
 drivers/net/tun.c | 88 +++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 85 insertions(+), 3 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 304adb21c6ca..661ad2341530 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -64,6 +64,7 @@
 #include <net/rtnetlink.h>
 #include <net/sock.h>
 #include <net/xdp.h>
+#include <net/xdp_sock_drv.h>
 #include <net/ip_tunnels.h>
 #include <linux/seq_file.h>
 #include <linux/uio.h>
@@ -118,6 +119,16 @@ struct tap_filter {
 
 #define TUN_FLOW_EXPIRE (3 * HZ)
 
+struct tun_xsk_pool {
+	struct xsk_buff_pool *pool;
+	spinlock_t lock; /* Protects XSK pool state (this struct's members). */
+	bool tearing_down;
+	u32 nb_descs;
+	atomic_t descs_rem;
+	u32 readers;
+	struct completion cpy_done;
+};
+
 /* A tun_file connects an open character device to a tuntap netdevice. It
  * also contains all socket related structures (except sock_fprog and tap_filter)
  * to serve as one transmit queue for tuntap device. The sock_fprog and
@@ -151,6 +162,7 @@ struct tun_file {
 	/* Protected by tx_ring.consumer_lock */
 	int cons_cnt;
 	struct xdp_rxq_info xdp_rxq;
+	struct tun_xsk_pool xsk_pool;
 };
 
 struct tun_page {
@@ -564,6 +576,23 @@ static struct tun_struct *tun_enable_queue(struct tun_file *tfile)
 	return tun;
 }
 
+static void tun_xsk_finish_batch(struct tun_file *tfile)
+{
+	struct xsk_buff_pool *pool = tfile->xsk_pool.pool;
+
+	xsk_tx_completed(pool, tfile->xsk_pool.nb_descs);
+	if (xsk_uses_need_wakeup(pool))
+		xsk_set_tx_need_wakeup(pool);
+
+	tfile->xsk_pool.nb_descs = 0;
+}
+
+static void tun_xsk_complete_n_descs(struct tun_file *tfile, u32 n)
+{
+	if (atomic_sub_and_test(n, &tfile->xsk_pool.descs_rem))
+		tun_xsk_finish_batch(tfile);
+}
+
 void tun_ptr_free(void *ptr)
 {
 	if (!ptr)
@@ -572,6 +601,11 @@ void tun_ptr_free(void *ptr)
 		struct xdp_frame *xdpf = tun_ptr_to_xdp(ptr);
 
 		xdp_return_frame(xdpf);
+	} else if (tun_is_xdp_desc(ptr)) {
+		struct tun_xdp_desc *desc = tun_ptr_to_xdp_desc(ptr);
+		struct tun_file *tfile = desc->tfile;
+
+		tun_xsk_complete_n_descs(tfile, 1);
 	} else {
 		__skb_array_destroy_skb(ptr);
 	}
@@ -2169,7 +2203,7 @@ static ssize_t tun_chr_write_iter(struct kiocb *iocb, struct iov_iter *from)
 static ssize_t tun_put_user_xdp(struct tun_struct *tun,
 				struct tun_file *tfile,
 				void *data, size_t size,
-				struct iov_iter *iter)
+				struct iov_iter *iter, bool umem)
 {
 	int vnet_hdr_sz = 0;
 	ssize_t ret;
@@ -2183,7 +2217,16 @@ static ssize_t tun_put_user_xdp(struct tun_struct *tun,
 			return ret;
 	}
 
-	ret = copy_to_iter(data, size, iter) + vnet_hdr_sz;
+	/*
+	 * The xsk core has already checked that the descriptor lies within
+	 * the umem. The umem is vmapped therefore copy_to_iter() does an
+	 * unnecessary and expensive vmap area lookup for each packet
+	 */
+	if (umem)
+		ret = _copy_to_iter(data, size, iter);
+	else
+		ret = copy_to_iter(data, size, iter);
+	ret += vnet_hdr_sz;
 
 	preempt_disable();
 	dev_sw_netstats_tx_add(tun->dev, 1, ret);
@@ -2366,6 +2409,39 @@ static void *tun_ring_recv(struct tun_struct *tun, struct tun_file *tfile,
 	return ptr;
 }
 
+static ssize_t tun_xsk_process_desc(struct tun_struct *tun, struct tun_file *tfile,
+				    struct iov_iter *to, struct xdp_desc *desc)
+{
+	struct xsk_buff_pool *pool;
+	int ret = -EAGAIN;
+	void *data;
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	if (tfile->xsk_pool.tearing_down)
+		goto unlock;
+
+	pool = tfile->xsk_pool.pool;
+	if (!pool)
+		goto unlock;
+
+	tfile->xsk_pool.readers++;
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+
+	data = xsk_buff_raw_get_data(pool, desc->addr);
+	ret = tun_put_user_xdp(tun, tfile, data, desc->len, to, true);
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	tfile->xsk_pool.readers--;
+	if (!tfile->xsk_pool.readers && tfile->xsk_pool.tearing_down)
+		complete(&tfile->xsk_pool.cpy_done);
+
+	tun_xsk_complete_n_descs(tfile, 1);
+
+unlock:
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+	return ret;
+}
+
 static ssize_t tun_do_read(struct tun_struct *tun, struct tun_file *tfile,
 			   struct iov_iter *to,
 			   int noblock, void *ptr)
@@ -2388,8 +2464,12 @@ static ssize_t tun_do_read(struct tun_struct *tun, struct tun_file *tfile,
 	if (tun_is_xdp_frame(ptr)) {
 		struct xdp_frame *xdpf = tun_ptr_to_xdp(ptr);
 
-		ret = tun_put_user_xdp(tun, tfile, xdpf->data, xdpf->len, to);
+		ret = tun_put_user_xdp(tun, tfile, xdpf->data, xdpf->len, to, false);
 		xdp_return_frame(xdpf);
+	} else if (tun_is_xdp_desc(ptr)) {
+		struct tun_xdp_desc *entry = tun_ptr_to_xdp_desc(ptr);
+
+		ret = tun_xsk_process_desc(tun, tfile, to, &entry->desc);
 	} else {
 		struct sk_buff *skb = ptr;
 
@@ -3661,6 +3741,8 @@ static int tun_chr_open(struct inode *inode, struct file * file)
 		return -ENOMEM;
 	}
 
+	spin_lock_init(&tfile->xsk_pool.lock);
+	init_completion(&tfile->xsk_pool.cpy_done);
 	mutex_init(&tfile->napi_mutex);
 	RCU_INIT_POINTER(tfile->tun, NULL);
 	tfile->flags = 0;
-- 
2.43.0

