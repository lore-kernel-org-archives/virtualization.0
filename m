Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076532;
	b=m49TnTQlzLkG3Gwfx75G53jHlSJbGTgkWSYJH+RX7Ca1cy0eoUUvUSGVouAe4lDUcKjV
	 OtLK0Tys8dUqOXlYy0Q+9ixEjXaxJB4U//9zJt5fzarSPDePYelGIezbdS+UM6i2fY1hG
	 F4shZ3vR0Npuu6yUYxDui4GTgV+VmGl+52iRMbXNcMKBmCT+DwjjL6S8XosL5WS6vs7K0
	 2pICyHpE10chW0ThGDeTspXOaTMsFidPCKDOGcGFoaLRvCwC+65Jwfi8BIFhHTo+iVMAK
	 +Hz5EOoI8tC78yGt1ngORAqAy8qJHtRKeh0xCFR8E1d1LjnVc3KhPBeese2nlOeMJCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q7yURq3LKyEl6ahXDvGflYBbKxiKnDcz+BzwFJqP5fA=;
	b=3t2JMazY1ca5guzvstBbHx/5J6rNv+qqJQS9koJgzZhx0zUnXnrKz7J1NwdIRWOJDh/l
	 tE32uqWIeQW2dFf0DXbFFrvtTDyH+dfH2a3RxOTtwL40LfZgosmpEi6L5j9uAoSdUyqCt
	 2VR1Y3tNwpmvXqp+j8IGYimUMSiYfKGrM2jEUDrXu74OeaZJqfrUSRbaWelEiGXiKcAwJ
	 KJJQsOm0JhY0/lNBweDTh6c8KQd4VjfMuY3OSZqYUsN4J73g6epSqskeWLF65K6ctNYN1
	 wE5ZewdKkIec9JQdhEOSn69pnLefSjDfWGBiQq9ERrcTlvEEPKsUAWqQCeEz7mu9Ysg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IU7zLuH;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F38606A33B
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 01:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F38606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IU7zLuH
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a3c08d6928so2755422c88.0
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 17:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076531; x=1798681331; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7yURq3LKyEl6ahXDvGflYBbKxiKnDcz+BzwFJqP5fA=;
        b=0IU7zLuHGCmF3/+SDq+tgvVCneR/zAsSUoNxIpOAsPEk6UNmm5ybHSOslJGbU8RAG2
         HUBtwJ+s/IntvESFEjL3zEW/tFasyAyATKrYlHloC+WLuHxeoj93nZvM/ItLdq31D/MD
         6s8hlpgK5+l2DDvJbTeeMLInvR4NqfFh19t01hh4nkmAWlsEXskKCpqbGJ0bGL6nma1H
         gn3evbjuEesAQ1vgScqPNWnCJqDSzs9T+JBVJNSPN7Gz7Y9SzoyYe+UjcqQHkB5ZiAIE
         UBotIgMtIRMTqggBDLfIGqaf56dOXaBdAgIWbwP+4+89ui084TfYQllzrnmy34Ge8Ruu
         daxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076531; x=1798681331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q7yURq3LKyEl6ahXDvGflYBbKxiKnDcz+BzwFJqP5fA=;
        b=hwTfX14dhP0qezaxzOIYXeGwD8iJJUQ+F4DqclBn8ItK+1jAtgoZ4mA7Zk1u7766Q7
         cRvk3s9FSfPrpcUjVDgmeo9CwsxmQpz2+SeO84n65B65ggZIL6P4ccDviyhIpS9ndZbm
         z0IxUenGgifGD1m9R0e+kDIl1A71AzTqjORqt3AjncuV2WLSkRQITqF000UetMuwHkEm
         A0AEKcOSRz4mrIQPbSswVw/e7VNcPuKbmjP2d6m8BGCm4jJzqGslz38ncVzwsRrAaNuF
         YEIMGM+AbVWZAGOjTNUskVasApF0CqOiI/E3FyMZsm3152ugPVBS3Ln7vKDbXORPq7Zw
         O9Mw==
X-Gm-Message-State: AB4q+uEA/EUN4E1Vjb6p9zR5+tRWjNLhnXrEI/KJRMDFea6KATGqbuFk
	9ahpV/S9+CiK8p5fRvmdHKwp+ewEKaSVlntNKiNnQeFS/gsDjGmST8R+
X-Gm-Gg: AZFdTZetKzqSxQHB+jdhYZqqq4homb+uUTwqaaEGexR8CJfkvORVJQWUqNrXd/tqvJH
	wU5DOlCiN8r8fILFblCLgCNeo2pm7fCCk7vXd0fgKYo0wT3+ibxFTq6XgzdjuarFTp5XhWowN82
	Db4PkKj6Ye/y/nSQ4yIJ84Zqzuwo5d9AKFpsYIhfGmiuvaV3a70iOluUzeKimD6PfdRgiUkCfIG
	OjQfufvzhWJ6DkS3WeeqehKVrRbWobsMOuKrBCvP8QDJvVIE06L+x7F2JLS7ivgMykjLNvBR3qZ
	yfsCaxLB1FrgL9tMqEPAUznP+cMW6hKFg+ktkFRiJhlUE0s4Dh6JZaxf1kndT2SqyKxBQ450NhR
	GsRaIoKDw39GNhMM2mmrt3tC+sIl+t8oVBluJJPovflMFMAm2cNWT1Ils09KrZWwnE96DFR3sr2
	iLc3o9QtaVHMrXdQu39Y6NKD4B9uasNsXISjhm1Rc/jCJR7cAjZSOYRWH74i7MG1bzUk4PwgjNE
	grPppkvFwc//cs+Ejv5tB9hOp8rudMX2tqiw/NQ12y2NsHcwrr0rsvcDy0p6kadWXixYFsMqO3z
	rzjcY7ReeVEWn+6jb5GSmBEwHnvzuxa54MbV7q48UTmDU7NR2JVuS+d/zv6tk4fEh8rRCERmRG9
	oV8BhFXNlaq6lyFxtlXszQP0JKl2Z+a4ilKLncxEe
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr5990954c88.1.1798076530990;
        Wed, 23 Dec 2026 17:42:10 -0800 (PST)
Received: from vps-3062.localdomain ([103.72.56.236])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm43914338c88.9.2026.12.23.17.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:42:10 -0800 (PST)
From: Quynh Anh <quynhanhhh75@gmail.com>
To: netdev@vger.kernel.org
Cc: virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	xuanzhuo@linux.alibaba.com,
	eperezma@redhat.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	gregkh@linuxfoundation.org
Subject: [PATCH net 2/2] virtio_net: whitelist the vq index in device-stats reply records
Date: Thu, 24 Dec 2026 08:42:00 +0700
Message-Id: <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
References: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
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

hdr->vq_index of a device-stats reply record is not checked against the
vqs the driver asked statistics for. vq_type() maps every even qid to an
RX queue and every odd qid to a TX queue without any bound by
curr_queue_pairs, and virtnet_fill_stats() then uses qid / 2 as the
queue slot in the output buffer:

	offset += num_cq + num_rx * vi->curr_queue_pairs +
		  num_tx * (qid / 2);
	...
	ctx->data[offset + i] = le64_to_cpu(*v);

The output buffer is sized from the requested statistics
(get_sset_count()), so a backend returning a record with a large
vq_index makes the driver write 64-bit values read back from the reply
far past the end of the ethtool stats buffer. With all device stat
classes negotiated and curr_queue_pairs = 2, the first write lands up
to ~3.0 MB beyond a 568-byte allocation; both the offset (vq_index up
to 0xffff) and the value are fully device-controlled. An unprivileged
guest user triggers it with "ethtool -S".

Only accept records for vqs the driver actually requested: 0 ..
2 * curr_queue_pairs - 1, plus the control vq (max_queue_pairs * 2)
when control-queue statistics were requested. Records for anything else
end the parse, the same way a malformed record is handled by the
previous patch.

Cc: stable@vger.kernel.org
Fixes: 941168f8b40e ("virtio_net: support device stats")
Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
---
 drivers/net/virtio_net.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index b2bf34a..9692950 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5068,6 +5068,20 @@ static int __virtnet_get_hw_stats(struct virtnet_info *vi,
 			break;
 
 		qid = le16_to_cpu(hdr->vq_index);
+
+		/* Ignore records for vqs we did not ask statistics for.
+		 * vq_type() maps every even qid to an RX queue and every odd
+		 * qid to a TX queue without any bound by curr_queue_pairs,
+		 * and virtnet_fill_stats() uses qid / 2 as the queue slot, so
+		 * an unvalidated vq_index writes device-controlled values past
+		 * the end of the output buffer, which is sized from the
+		 * requested statistics.
+		 */
+		if (qid >= vi->curr_queue_pairs * 2 &&
+		    !(ctx->bitmap[VIRTNET_Q_TYPE_CQ] &&
+		      qid == vi->max_queue_pairs * 2))
+			break;
+
 		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
 	}
 
-- 
2.47.3

