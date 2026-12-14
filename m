Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232437;
	b=YZ3DTQgXrY51Tg/VuklSW/V1LQnh5TXLAhWbFO76RBClqySinFTXddyfp5A46IttLfye
	 pM7aMeXRrK1flDHFjyI2nwfrKLQvIP1/i25BUDBwrQjm3078A/JL64i8WIoqPoS36Ttq3
	 8yJHJBKS9H8NNH6ltC6Cvp3wRzdIXBsN3izzrx7boxwhAzP1UDz+ElsIhm0OlTS2cCPps
	 WnbVs8JqgMTFLcANISRJFWqrWReursQz654wJ/fMdGk1j4rVq0iaE5NCgRsCXnkOHz9Tu
	 FKQfrlnEZC39J+bJRpov/1ae8ZbvkzyroPir82ccDek9QSxNNq7C8R9wIKt5QQ9TkAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lC1awUuLawY2nI5kYJ5TMP+RhcUBXa+pGSqzpb5spfI=;
	b=zJWEFTLlBYZGmhav+lKXP8e7HtFM5vKK/AITIFHAmYCcpa0lIYwsQwvO3tezu3ziV0mH
	 vlFMdYj6/ywceTC9lVt+JhmoPzRx9QoGH5YsbAaQSFpqfzRMGOqAfi7NN0zthFbZoc7uS
	 239J8L5Rkx7LwWIEeDk5/sV+46/d9kATL+iJ9Tw+3cWn2nYjrcotpTyaHeT2R+9R2TSKV
	 nuRm7NoFMgs8UhEFqnb6hjIa4gcHvYz704poOtksxlhk2lv9uPXfi0nVad4BEHfsJkojp
	 YcyMNijQN6C+b3dmbP5CPbBRT2Jk0f2riNNZKpfRhmPgsV2VQ1kQecO5tqGJ8isFZ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUUWgb+Z;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD65606A33A
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD65606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUUWgb+Z
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1babf0ab1so467076a12.1
        for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 23:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232437; x=1797837237; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lC1awUuLawY2nI5kYJ5TMP+RhcUBXa+pGSqzpb5spfI=;
        b=gUUWgb+Z/GPwaKzhO2Dqe81o0xQtCwW93R7RjNsyoGWRPmbxZTLTZDpAGmR4/jfCPQ
         e1vegLr7hKMPVJWX8z6URYopxXiV5WHg630ULpXwb+XkTTXb9qkUe8DIFNNSWADZ5xPo
         773ws7FE76/yMn6UGQTy6YXLTqR3lGUVNuaHv4TMz5SXA46NwJ5PkvAKoA1D1cwj3VJb
         sJ/tmgtP3DeexyPXgZ6Rey0o0ZKMIJ5hqQirhPvdSv09Bz8hjGazeB6UaQq5/WCiDfVv
         WXTgQiWBmJck+NsBJ7VkOKAB0xzxxXoj5BjmOZVL5cSBofP7t8FZYw0vDFBDTG7N23Tu
         EmuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232437; x=1797837237;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lC1awUuLawY2nI5kYJ5TMP+RhcUBXa+pGSqzpb5spfI=;
        b=c8oj4ExoXVHIpoetrCiU12NmEKXXzJJ4F01LRKpKEEbTYqqq45vRawWILAv4HnuIlB
         hKhC//BSGhtUe7BDNi5xGmOlSR1HeefC0D7YZ3WGpb1TTRDbWuHxeUwU1CvN/x/MimKB
         XFTsiqB3Kaf769oPUAzJH2zgPgdWWhkf3mPo+BMQVczrANGI190NNMWLg2ps69ervwbX
         su3aEqqPTUgjgfmNY1sG7QZliATvP3BNf2QVMsKfzj7KRtrlX56cwgmFnnsab2uVR8uF
         NxwX9NtFgv4rWHFhuAaD29zytTGkYEMfuIWGfiVRzVqgJ8ijvfZvMK8MxvOFrx5U56E3
         SJxw==
X-Forwarded-Encrypted: i=1; AL+hErFHtlJxkfBBvBu2WurAlljIhTkIcEfthq4VQr1grYYhZv57Rt9I7jTn9LBPd92gs8gmeCpotJqKDCiB3s+UEQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z//vhZxjPbUj72CWYqgR6z20rKMsqpa57Ii8PUHRxO340msMywb
	L+BAmgBPrNn6HcyjHnQM/dbnXHohYsvHAaHlM4Zh0G3VGSS5LWGrchM2
X-Gm-Gg: AZFdTZfcC5t+MBCsl9GOhj8ZmDcqt3elqBozPVrVAa1J+4yF+5gMxrn5mRpz82+w8zS
	52uijUITcKcg8RTgt0KQj9YmDLE5NPlF7BsSETPDPiFDCtT5LURrtPX7R/4aCKTalroXnYmUiGr
	ZOV2z7xrXOeiFMoeExLfJ/3Dmh9+EaUkaIh/P9KFfS2m8PBgqWdXvcMLmIfCiJIlNhM+EQJHWbw
	Q5X9UovcqpG1H8AuKf102wI46etKsqqlO+B/MYJOGXYPL570AklqfbhwnpwZyPGOeMtDTFEeCmI
	0nynpER+GxnoVO01Ep3sVfb1SEh+8OSg0PylSx5SJz9gKkWq0nOAtY99E0o6lB6/PBdlFmHkmhA
	WFvG9gUSF/ftQyc8BPa/6gXAWuDOVnECHgXygLMHKGFA3ihvM8T6R9RP4UH0mbGOlBt6JAJzfjW
	UPB52qdbipgmyNTZCJG9S2hEBQDWFzPDYwFI5dqzGsBmyMPpUvMrGlA6fVVZWebG7uP3fHqqqtK
	HmpqNgdEOh4JKOrGEQOjMScP3yxWCj+xdgTp3abEyImw+LoJsxilXn78X0j7v04cZnXC00EmKZ8
	4hdkiXGebJ8MTSI4E5kcZdRKZlM=
X-Received: by 2002:a05:6372:45ae:b0:3eb:affa:32c9 with SMTP id adf61e73a8af0-4233b54e7abmr4739786637.0.1797232436226;
        Sun, 13 Dec 2026 23:13:56 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbe43d4sm2546760a12.20.2026.12.13.23.13.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:13:55 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: avoid empty entries in the bounce SGL
Date: Mon, 14 Dec 2026 07:13:12 +0000
Message-ID: <20261214071312.15129-1-physicalmtea@gmail.com>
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

The misaligned I/O fallback packs data into bounce pages, so it may
need fewer entries than the scatterlist allocated for the guest iovecs.
vhost_scsi_copy_iov_to_sgl() still fills the entire table, allocating
unused pages and passing trailing zero-length entries to the backend.
With iblock, those entries trigger a warning in bio_add_page().

A 512-byte WRITE(10) split across 257 misaligned data descriptors
completed with response 0x00 and triggered:

  WARNING: block/bio.c:1052 at bio_add_page+0x1f8/0x3e0
  Call Trace:
   iblock_execute_rw+0x3f5/0x7d0 [target_core_iblock]
   ...
   vhost_scsi_write_pending+0xe/0x20 [vhost_scsi]
   ...
   target_queued_submit_work+0x56/0x160 [target_core_mod]
   ...

When the bounce buffer needs fewer entries, reallocate the SGL to match
its page count before filling it. This also puts the end marker after
the last data entry for target helpers that walk the list with sg_next().

Fixes: 5ced58bfa132 ("vhost-scsi: Fix alignment handling with windows")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..1a8582a3ca41 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1090,10 +1090,26 @@ vhost_scsi_mapal(struct vhost_scsi *vs,
 
 	ret = vhost_scsi_map_iov_to_sgl(cmd, data_iter, &cmd->table,
 					cmd->tvc_sgl_count, false);
-	if (ret == -EINVAL)
+	if (ret == -EINVAL) {
+		unsigned int bounce_sgls =
+			DIV_ROUND_UP(iov_iter_count(data_iter), PAGE_SIZE);
+
+		if (bounce_sgls < cmd->tvc_sgl_count) {
+			sg_free_table_chained(&cmd->table, vs->inline_sg_cnt);
+			cmd->table.sgl = cmd->sgl;
+			ret = sg_alloc_table_chained(&cmd->table, bounce_sgls,
+						     cmd->table.sgl,
+						     vs->inline_sg_cnt);
+			if (ret) {
+				cmd->tvc_sgl_count = 0;
+				return ret;
+			}
+			cmd->tvc_sgl_count = bounce_sgls;
+		}
 		ret = vhost_scsi_copy_iov_to_sgl(cmd, data_iter, &cmd->table,
 						 cmd->tvc_sgl_count, data_dir);
+	}
 	if (ret < 0) {
 		sg_free_table_chained(&cmd->table, vs->inline_sg_cnt);
 		cmd->tvc_sgl_count = 0;
 		return ret;
-- 
2.34.1
