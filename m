Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163543;
	b=epkzvcdIAQ7xBcAKa/jiksSsKbIr17qGYqkvkZpqfjJKqynbN5GR/jAc+zHg2z2PfeyP
	 cNfB2J46I0IYmXEi0aKTzgNbGzRrqdaVq48c+2mp2bUE5LfeJqnh1Rr0jVS3ToYPpvzjy
	 1HO3vfUhCTDIhItHMUcc6YoiJuGrQTYQKm0ndyAThdzgs6v7YQd/Z2iFR34n7iyOft85O
	 BBbiGetbOxrOf+/MDMBWcbyPzKMUws6PSAbAhgB0t0bVVXRQxJhGENcyTg/+STvsVWIXh
	 ORvppCqaIPTJe8hdIoFMwo6Kxxm/sz4HW7grJY///BuOVfx1EhjuNxdr1LM8tEbvj8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163543;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 X-Mailer:X-Mutt-Fcc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=UZ48MngefBJdWf0J8QKgc4p/60pjqTYdCLU+OvMSko8=;
	b=ELLImKQuBK6DEWUAp8l15JJ1UYCG41/EJTD51Om95nPmIGd5QspG7+MWHhX+Dn9PlwLp
	 Gv/VMNVLO+1X13oTklGTJFLlhpOM7cFFZgFuLKm3/DXKrdiHx0T9xwWvYIR8PRStsxxYp
	 BUn0KQ9Fj92e1JSzM9Dg7GUHL9a3MK3kIpHTnHmMuYL9P8YMZJvctaGrXEWNIuXZj+dwK
	 RliHHuiSvdKt5jKGg7qmzUsYcLoPERXHrK6H1qcNONyvBeUjFt09eMCpaHk0ltnCKczKL
	 LHOXSgl63uzR3PtaLqP3WXMcaw/kPqVlUbrs159LJQdLRuvhf1Ivcp6mOXUxV+yGDWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cMsjJOg6;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB5E606A325
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 22:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB5E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cMsjJOg6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796163542;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UZ48MngefBJdWf0J8QKgc4p/60pjqTYdCLU+OvMSko8=;
	b=cMsjJOg6SsWAL4sEa6Jc4FX68R0cK/RZx2gysfoNqxqsmXMDKzjyb1Lq8soMuZeb17c3yu
	HePy3SAQRDOjiIBfjzjMaOwEGCZEDzviki9gx3IFfLK8yMRYeOql92r/7ZDcF68mmCBofw
	nVvdbn+C4sso29gIMkXxtPXpsdMwQdM=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-108-f_9ERTOfN5yRTC_3MO4gDQ-1; Tue, 1 Dec 2026 22:19:00 +0000
X-MC-Unique: f_9ERTOfN5yRTC_3MO4gDQ-1
X-Mimecast-MFC-AGG-ID: f_9ERTOfN5yRTC_3MO4gDQ_1796163539
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e1d839ddaso7108403f8f.3
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 14:18:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163539; x=1796768339;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UZ48MngefBJdWf0J8QKgc4p/60pjqTYdCLU+OvMSko8=;
        b=BtcTXeIk6islRh1FwqybCxgXLblJDkz/tYN6xqDktJk6/y6G2Ukof8kFV3cUHbzK17
         Do4NHtLJGZBuAcmND/V0RQp7pjtTainZR+soPye6qtGvaAt5SnTLys614xRhKBPhNYMS
         XHDev6s17svmtZLym6oh8dvV4yI/BBEATwkN4Gqm/UVa7jk+5GGaUpuEwp7j5q0bXw1G
         oAAnzFvVQ1eYDW++CpRDGZBFG6WlU6usvZDVHNqoj85wErAXmMfBXO/7n+EwnSVhLUVP
         ILPKoowM+a2svUZMWfzBS3RaMh0WUawCHNoBJaJA8i6SUN7A3kx/Hb65VEtedrFYHf43
         DSpQ==
X-Forwarded-Encrypted: i=1; AL+hErEOYCFwvsp6HfYM/V9YImTCCfVEak9okc8AtXylTSXpJe+a/Lf59g/LZm7ZMDKbdM0xgP5DpA2ZFsCOUnCUAg==@lists.linux.dev
X-Gm-Message-State: APuU4Z//A/UMEo2aI7aZHwCjNyaW6vovZ7nYCuDxHBw5d8x2XSF9TjQE
	OKLnBqcNoAv5FbQ/jwhX36Gz23OBnWNhJreWVmrmRinHY+s4llRZnAP5ETK5U/aRR1S5sEPqkoj
	DE2L168y9i2q2Adi71ROp/QcfEcRmDo71luRumShQQ+SOhG6tzCG794r2/2p2JRKuy09w
X-Gm-Gg: AZFdTZewJbAkZDJpOw7aOdqVaaJB6yAKTDjSDYw8oShKemc3yNfsNaFIil7yTVtYPoi
	3g2KFGVhXLcrEjOjul69F1Ie6OHAi1IkKDbQ4befBaHbMoMlqXu9XXmAq/iJzAOz6ZISJ5O1+fb
	SDPdKxbMZGjIHIA64a/f5oNl3UXAZDpdSht2h095Ss8gzuWpt8E5IBmE2ia4bJs9BU/osRmGtBP
	TiRZj9anjoteBgwbNy0lVK75BrgsY5yxQcxrxvsJBgwTv5wNvZpx5kt0IuxwW/UNRb1XIlbb5lw
	iO2gvddRJ+V4qDgs7NZQZn5Dg+QrDxJXXcKTj52KyZ+Ub5P2aSyVhp/Shjcc/iChWeKToyLDR5o
	EProkhytT/jSHsn6Jv5rakG+4aOU0ae1sU+vWLPKKjQ==
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr761271985e9.31.1796163538617;
        Tue, 01 Dec 2026 14:18:58 -0800 (PST)
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr761271725e9.31.1796163538138;
        Tue, 01 Dec 2026 14:18:58 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm73481653f8f.42.2026.12.01.14.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:18:56 -0800 (PST)
Date: Tue, 1 Dec 2026 17:18:53 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org, Seohyeon Maeng <bioloidgp@gmail.com>,
	minki@morningstarsec.dev, YanXin Li <fadouse@pm.me>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Linfeng Sun <linfeng.sun.dev@gmail.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org
Subject: [PATCH] vhost: reject used ring batches larger than the ring
Message-ID: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tC4llr8yqGyQswLFqs9LqQ359hn0DnusKwIPvOc_B78_1796163539
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

A compliant driver never has more than vq->num buffers in flight at
once, so a batch accumulated before used->idx advances never exceeds
vq->num.

Reject used count > vq->num in
vhost_add_used_n()/vhost_add_used_n_in_order().

Cc: stable@vger.kernel.org
Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
Reported-by: minki@morningstarsec.dev
Reported-by: YanXin Li <fadouse@pm.me>
Fixes: e2b3b35eb989 ("vhost_net: batch used ring update in rx")
Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring entries")
Cc: Jason Wang <jasowangio@gmail.com>
Cc: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---
 drivers/vhost/vhost.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index d1831f4e09981..a00151932e4e5 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3181,6 +3181,7 @@ static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,
 {
 	vring_used_elem_t __user *used;
 	u16 old, new = vq->last_used_idx;
+	unsigned int total = 0;
 	int start, i;
 
 	if (!nheads)
@@ -3189,6 +3190,12 @@ static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,
 	start = vq->last_used_idx & (vq->num - 1);
 
 	for (i = 0; i < count; i++) {
+		total += nheads[i];
+		if (unlikely(total > vq->num)) {
+			vq_err(vq, "Added %u > %u used heads\n",
+			       total, vq->num);
+			return -EINVAL;
+		}
 		if (vhost_put_used(vq, &heads[i], start, 1)) {
 			vq_err(vq, "Failed to write used");
 			return -EFAULT;
@@ -3245,6 +3252,11 @@ int vhost_add_used_n(struct vhost_virtqueue *vq, struct vring_used_elem *heads,
 	bool in_order = vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
 	int r;
 
+	if (unlikely(count > vq->num)) {
+		vq_err(vq, "Added %u > %u used entries\n", count, vq->num);
+		return -EINVAL;
+	}
+
 	if (!in_order || !nheads)
 		r = vhost_add_used_n_ooo(vq, heads, count);
 	else
-- 
MST
