Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878808;
	b=sJVJsewg0DBZ45e3L8qD9dChIzNGs1MzMdlL7TYfj6vl5VyUlC1IRDeasZ8Yw5V5Tnt5
	 ISmrt6b3DfPnLctKaZw0x+tsMsx+X1A1RaWgOc7cXn0UmaTSHouJv7U8287++EtYfYrMV
	 ieVa8jgp3q/DzpfVYlJViQE/oC2p/oQAYXhX5OZtTM96GAfU+DRp8/cWwpuoylsoMzHJM
	 jvP3rbVDuBfF7o0MXiQePrN7LqsOQirQ0JFRZ4mwKvRIC1RhV8z5X0b6QzDJNAN3dVcoq
	 XS+amwjRoghD3M4IC/w3mkIBlf7abUwRdKeBYRfCUvyuPgsK+SeBIiPHddfYBtqecwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vGz1bAmmRT6AoKMMwfMo6XIOxTQjVVxFTdqe1O7ngfY=;
	b=eNJsykkfifIwWg/z270DThCWb1cDZtQU+QaZ+B1GCgTiZpE9jpTWAlBc2pZ2x9eFy7eS
	 RV5dk5nls6Iaxq0hdAEJBOe0MT9PJ2X3XvapDgxB6CxsZoGsJVZcjJ56qadiOl2M1hGY7
	 HxOGfmmprbZQQkB3memgW3Qdc+ER/cyjmIOYwHC3BhSnEKQ8NJj8/xR0nNg1jjv7JFJzE
	 8x/2mCLrAdpYi2zAThrLrFQRkm1ZOUQvPGq0Tn6/7iw3IMWbuyd7r/Pxk0KS1xCMoMQ4M
	 YO17SuaJ2zRSIRT0feM0UOkwgGyq4taA+giFPuEbjEpArD5lMXpeEFxe8wAdH6p5Vww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=neG+1umi;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B8B606A683
	for <virtualization@lists.linux.dev>; Sat,  2 Jan 2027 08:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B8B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=neG+1umi
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab327ff1bso5794264eec.0
        for <virtualization@lists.linux.dev>; Sat, 02 Jan 2027 00:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798878808; x=1799483608; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vGz1bAmmRT6AoKMMwfMo6XIOxTQjVVxFTdqe1O7ngfY=;
        b=neG+1umir7vZZq57SloO3POpia2jieongtnDhBawFwt6a+7910QawQwD/L7381NOI9
         lGvHyo/+EH85U1L1ewCBniKMSl7nVi/WMhXJHtM+FwCRiwl/sSGfGGgg6rUq+ibC1nUo
         +UDVy6WDmlx/M4M8qA9Iq1hEjp7DLjpdcM4Mi3UUEGjHKDFaZWOd+kAbMBi3DHo6MAWZ
         oeQUP/V0FkoN7/9pOyYIQK/XKuXt3MjApWOJ4MsEf8gFcxl/nLvEBVxBkT3fp8asl8+V
         GlGDAKic2HGYur0b841qBH0UoevYahMjz2mdPC0urQPJjU5bOPSjdttnD5LeWKXaBS0y
         5gCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878808; x=1799483608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGz1bAmmRT6AoKMMwfMo6XIOxTQjVVxFTdqe1O7ngfY=;
        b=x/BatzNCJyRazMKsEnVkI5Mv3qdgG9WJbGkfEwaQn2gDAAASHlKe5c/0h0FkvIUTXO
         Eb8kEUEVompVk9unRD4I17hZ9tB6H1yk6R6NEJqipLOGigXuuYEJvfkZnXUfjkBhrqMR
         EA6tD0WCIMps1MiBIIO/Fy4/UD0nKnzRMr0xNlDcrlI5+ropideLs1/QoSm0UnpW/Cvk
         LnS7Xl/dOFM4RzsNANzJ8hCEcMcIIFs4LsJ7ieX7TlduVKPJLtq0xLgU0ksaHyCKVgCB
         C4qStUw8aH6cPkbCrSo3tC44Iy6nBOE804xPIkJ/nozhVKkvwkK5Yf7OwtUQViq1K5BM
         29MQ==
X-Forwarded-Encrypted: i=1; AL+hErEPEWDrnJBT1Vy9yxwNKCThekWIAAuqYim+VX6YXUxxSjTE9qG7CUwwurJU3QI34LwmXBeKbY6SpdSL6rDGWQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG5pfa+P5JluJ+tL6y9dgJmLyzwqCk/2M1qFUxs21fsMymEWNoM
	hGpgTNyIEAuc33G8qFFJzLQJGpYWcVMa1GHXFTcJoFhd82YVgU0aqUoF
X-Gm-Gg: AZFdTZe6VXmhkS7E6CBZrf4+5vryKdkxk2Ves3YYlf4XLjBSolx8n3/GKPge3/AR7R6
	f8sTFk1jdMGHpT1dj5UU88pKIk1gRmZQN/W9jCl75UBc2gWPanoPvpxuRR1AGl96b6bDU/aAVW8
	TD+zqAIpD3ZG9FpIi/Bx2QG95U6QUWU54VF4COzs/5FTg5D+SsJ1emtexdIhIUVwSwN9Id22z/f
	VaNdNkO4JXP49cdAqv3WvMjdpUkoh1noo4wD3hdyZl4B/6stMmqGNX4G3V/dgF/Nc/a+N72tGOP
	kUrwdI+VIORBtNnN7enWRsJoBO3ItZbBzmuq6JVN4ldai0jdPj+rXUGBxNIFOQqyd41/ZD726r1
	OaAgo/XCCGiPxP9KNBX3cffFSjcfQTg+DXsEPYA579KIwKkbMJ8TX9zBDsjxH6JqYLolZkO4MUN
	0E3tU7xil/7DkcMYFmyQzVmhzBOGis/Ur7sJJSPke7GU3+1SetibwjV7BJvuuLC1kwj6W/QbRG1
	77Q2aTbxolKi5UPmUZLgc4eWwEpGblglaVOIWbi55U8DmN8bPFrJes8aXvNxCopp3/OUXCyLJx0
	Y40P3tpOxV7gyWtTUoJ+SrTHYqn9eJeruPYs
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr36081255eec.3.1798878807090;
        Sat, 02 Jan 2027 00:33:27 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm78193639eec.13.2027.01.02.00.33.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:33:26 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] vhost-scsi: sync RCU readers when freeing workers
Date: Sat,  2 Jan 2027 16:33:21 +0800
Message-ID: <20270102083321.642245-1-0xbeac@gmail.com>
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
skips synchronize_rcu() in vhost_workers_free() before freeing the
vhost workers.  This relies on the assumption from commit 5efd97e6f0c7
("vhost: synchronize with RCU readers when freeing workers") that
stopping the virtqueues in vhost_dev_stop() prevents any concurrent
vhost_vq_work_queue() callers.

That assumption does not hold for command completion.  The target core
calls vhost_scsi_release_cmd() from its target_completion kworker,
which queues svq->completion_work via vhost_vq_work_queue() ->
vhost_worker_queue().  After llist_add() and before
worker->ops->wakeup(), an awake vhost worker can run
vhost_scsi_complete_cmd_work() and release the inflight reference,
allowing vhost_scsi_clear_endpoint() to finish and
vhost_dev_cleanup(&vs->dev, false) to free the worker while the
kworker still accesses it under rcu_read_lock().

This is the same race fixed for vhost-net in commit 803b45f83129
("vhost: synchronize worker freeing on vhost-net teardown").  Pass
sync=true to vhost_dev_cleanup() in vhost_scsi_release() so
vhost_workers_free() waits for RCU readers and flushes workers before
freeing them.

Fixes: 228a27cf78af ("vhost: Allow worker switching while work is queueing")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Resend after mistakenly withdrawing v1; describe the target_completion
  kworker -> vhost_scsi_release_cmd() -> vhost_worker_queue() race path.
  Thanks to Ahmed Abdelfattah for pointing out the reachable path and
  independently reproducing it.
- Update Fixes tag from 5efd97e6f0c7 to 228a27cf78af as noted by Sashiko
  and Ahmed Abdelfattah.
- Rebase onto 4282ca8931bb.

 drivers/vhost/scsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 53fd58c..964caba 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2444,7 +2444,7 @@ static int vhost_scsi_release(struct inode *inode, struct file *f)
 	mutex_unlock(&vs->dev.mutex);
 	vhost_scsi_clear_endpoint(vs, &t);
 	vhost_dev_stop(&vs->dev);
-	vhost_dev_cleanup(&vs->dev, false);
+	vhost_dev_cleanup(&vs->dev, true);
 	kfree(vs->dev.vqs);
 	kvfree(vs->vqs);
 	kfree(vs->old_inflight);

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.53.0

