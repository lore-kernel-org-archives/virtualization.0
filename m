Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749112;
	b=MfAZtP0AoZUBLYudsXxA7oNk1m91lmPU63vb4Ee/73IjIgRqTe/u0zXKfXph6VqMuYjP
	 ajBSyOIYQc0qoV0fqQYCZ8gUMPc8Gw9CCakoc6aShq/hpEBIkVpKl0qP1Jg8x2BC0rM67
	 22LplxLeUFrieBl7+maOKsE1wbhzROkJZSFNiIvaEHyF/hHqBQVz5BQD9U6RiyQJK3ffJ
	 GxA2A8wkvA3CqE4H3K7hphnfkzhqZE/S+Vpy0MRvbexN5fQVz7qe3KbC4sEYfgOBu+PUU
	 PTbeGI0JSm5/POldyjbeCYCb0nWlD2ZOHye8U0MyTsdXuadLgA4KUCEAVdzk8nkv0LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Gf6343huZk51XZNX/qWnzZir9Ic1XoIr3GwjNCkm3c=;
	b=M2NAPTgLUp/z8U7u6VmUXkrAsvy62LVE4l1/NP8AeDIpzVkv0aW7ieUTzZvm18ZHZIlf
	 qeyx+BafWBYU1LWoTFtJeIdOtoWerXlLjNhyFvsskEF0uESNWyI4kKp1zazKpxkVQb6pl
	 dTkgojqZfNtc1EJZ4xPKLSAhVpWfPfgZBNXrRuSzW3Vka3hE5jFBcXTWMM6KY4qHd03we
	 11QQW8mV46F5p4v9VGlJjanefKM9FTWUvmmdSigYVUKZkNG7yI2w1o60aaLn1OmwV5S21
	 L+c7nyCz3/yeWmj/B7/FKsIRncnk94ay4u9azlZKU2wSb5b6B4SFfP6GrJy9zov7Wbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFpQfZ46;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1B7606A684
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 20:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1B7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFpQfZ46
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so3388620a12.1
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 12:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749111; x=1799353911; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Gf6343huZk51XZNX/qWnzZir9Ic1XoIr3GwjNCkm3c=;
        b=bFpQfZ46r3h9GoVIevldfcjllEDbLjlxFWBZ7MKYjSVapgRs8XwjwbNMtDbhKg0D0k
         4FivYQiGhg9dEgL3ELGbETPWRqu0g7si18Ada4q/EOY4Qei7jzwEq95wVyHtCYns7zL+
         2xX91Dw4irL/k7+etHa+SmT2i9R0qg1CPKDbndIF8zYYqkb81Iv3erDpHjO5/LKY90fo
         1y7t/AFwmH3jZxFP+VVZwxeH/R7gWBSNEvDpPOu5t09tiDToMuJF105c66XxCZ4mNQ6D
         0ceJlzpPHx9NlXblEKuUQWWWnYZMa081fBfdiPNiON2hOSjyCWpXADLiINXvDEi2Hjgq
         FQKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749111; x=1799353911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Gf6343huZk51XZNX/qWnzZir9Ic1XoIr3GwjNCkm3c=;
        b=JjwlnozTx7yuY2Cx1g3kasM3DgaC7+EAVRF74R77bT2Zf+3JpSGUj680KfU2e73Lok
         HfJn+BKH6hnb99OLzZAuLGi4E0HVo9OzvDSltrD0Yg6xSPuQ4ZYYqmvNat11OYHnp8By
         7iyHBWHG/2SdaWF2RNks/6FjGKm7Psp+Acar6qaOSV/Ejlgyth1Q93G9YfGRQaiLnZPF
         g35qhDAVGitVjP1V8qQpQc6/V8aUD4Yms+0YnrCatCOMhVKIpRUxX2H6WHkl+Rd8ql2K
         PwEHYauqIZMe70KllaS8a33K+OwRkd79WQndS8KnvO+MNhFJ5tpVvaXg6PPQ+h766CXD
         SXaw==
X-Forwarded-Encrypted: i=1; AL+hErF6AnGjPuw5KL91W5zqHWOTiSuqmEDrDLj99Ict9O1s9SWIp7q0nNLjKhwDs3+qvocASD7IDXnSuNm0T/mUgg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEEvh+Cspgal7Y0/igmJPdNjf1KNVgOjuUZrZ/XDo6zCb4TA5bY
	BF2hGI4gdVTZINZ4se84ozMCnFCKTQtLR6x04ahr32fJPIdsI/MrVtRb
X-Gm-Gg: AZFdTZeHKyqmwHBHiIBZYkjyAtiqbrnw42rQ5mnmcyt6L+1eU0pYUrtK0MaJaJy+Llo
	Dsjh6mwDvMuO7eDeqEN/ZAKQ1iX7zXIH7qU67SKfFnZ3Tl82GmQeyuqPOw35lWFyQKcFLQyCpym
	IjflnIjBsyfMEYL4Du+y3qaLeS4BrSX+c5IOoP9NADezn6m62jrlpdKF0nPKKobYxQIpLEUvqEu
	1wcZraoabv2F8wKqTq+obzuhGPEew70cKdRm9SA+YqSAQYCPl+lSK+90B2t7ibkm/KWbKE8G57g
	KTRY/KDdO7DRegAXIXUGDej/N/uKtbwynuVeudRAIzDKdftIpS5NUcq8/3AWhB31otCPCptcQc1
	Qe51G1FdyMoy8BC4uJ5dvSVznYSA+iKnd5ZteIue4VgF0kjc1UXEfDsilnwYRnsgc2r1vzu6jj9
	ETaCQw1Nl2MX6pbcRV6OI5SJx5D60L0fDi7ThuWZxo2p2+pzILbaa7qThdirbS4zc/GVfYdbHX8
	Wd6aLp3iuNSoXJylow05NswTT9ExWHn9FFtsVuSuGuXxCaA+PWse3Sas/IVp5lCfb1rRTtC8W07
	71XQBZxd9f0KW1k8xNZAQqCqNNW715W0dig=
X-Received: by 2002:a17:90b:4c81:b0:3bc:787b:30bb with SMTP id 98e67ed59e1d1-3bc787b3225mr11428575a91.42.1798749111055;
        Thu, 31 Dec 2026 12:31:51 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm26516102a91.6.2026.12.31.12.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] vhost-scsi: sync RCU readers when freeing workers
Date: Fri,  1 Jan 2027 04:31:45 +0800
Message-ID: <20261231203145.3228893-1-0xbeac@gmail.com>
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

vhost_scsi_release() calls vhost_dev_cleanup(&vs->dev, false), which
skips synchronize_rcu() before vhost_workers_free() destroys the vhost
workers.  A concurrent lockless vhost_vq_work_queue() caller can have
already fetched vq->worker under rcu_read_lock() and then queue work on
the freed worker.

Pass sync=true so workers are only freed after RCU readers complete.

Fixes: 5efd97e6f0c7 ("vhost: synchronize with RCU readers when freeing workers")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/vhost/scsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff0..62c4a0e 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2448,7 +2448,7 @@ static int vhost_scsi_release(struct inode *inode, struct file *f)
 	mutex_unlock(&vs->dev.mutex);
 	vhost_scsi_clear_endpoint(vs, &t);
 	vhost_dev_stop(&vs->dev);
-	vhost_dev_cleanup(&vs->dev, false);
+	vhost_dev_cleanup(&vs->dev, true);
 	kfree(vs->dev.vqs);
 	kvfree(vs->vqs);
 	kfree(vs->old_inflight);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

