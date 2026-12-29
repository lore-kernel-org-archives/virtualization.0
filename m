Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579870;
	b=IMVGEt+LmiGBPAkh4GN+7Z5iogTMzKh6AT8FT7EyuDFvJ4nW+R8aCVSBvw2AekXuRDhH
	 iSo87C8Wwpuh52YexRYtdMJwFt6mhGz7Y549qNX83m6nAHuGjfUAyLw/+b349f42NNFau
	 SHAlf4gwQQuEFkZRiQrYKfU88WQy9ZAy+xHkn3bpjTN8/ZJ3fpqqWi7Ae7XEyOpAC3DWq
	 XXstQNbhxXCabNxUCuF/tjjRzh6v5q9gXET+qCIWVspfCFRdymeDeUE3ZjNczdwFi4UVa
	 h5HRJh5ekrxbcI6T6UoIt+jmGEFu12wU0/mZ5t6tRrOJSUT1J5uD9o7xxTSb8QopQ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KQsDtNoT6lFilWNMfoRdKO5dWQkCbD5S45WmQmjt30o=;
	b=bqcqCJeV++agcb3WYHGQXMcdQsHxYuId/qndvPL/Klt5H6c8pCfMJausR4jTWWZROp/P
	 TXAoN1rvmzi2+RWSZ+lUzwxnvKaMSSNFykBee3y1uS79c+W8BIn11wc5VglHmb1IEDpON
	 xOmGmObvKyPyt+zzTCjN76JGBf7CORqtjKlW2Vhq7gTHcClMfLyYUADIHUkRkMyQrmZc2
	 zN5Cf02zEd86o0D5WEEY3G19KO0QKqg6SjpZKwoA5/jJZmM1gcDnviHrt0IizpPJTotSv
	 mlwivs5toxuUMAES0tDBARlCNNrYlc0gMH2rnQmRvxeVGRFOiAugIp5CfAgUTdCxNAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChT+bsfp;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E7B606A335
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 21:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E7B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChT+bsfp
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8665653f0b6so4691524a34.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 13:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798579868; x=1799184668; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KQsDtNoT6lFilWNMfoRdKO5dWQkCbD5S45WmQmjt30o=;
        b=ChT+bsfpzuj/kWJ6U5/8YZGtYw342JzSQZvCTu2lfBpPSLDCEiStGuHW/VmrNRcmdt
         TmJcLgI850KFNQsmROmjy16nO1jAPS/ghnKnfU9PVwiAZMNEYHxkhXAwospIDCi/gzkH
         yb9qhfFO6aKfNuX+LJuo6N2wqaJ0fr8DIk/ayqlvC0UnAZrlZjQdZf9NpQtMfVuWO2HJ
         oghlERkt7BcFuCgzMM89lLTRDvYOMBmj7SxGCzG7T6FTSR0g3zCch9PQlqRjZd8L9Q3e
         +sDiR/lsU2+o36V0Ye4Z0bYxT1qCVUxXgrvDmbGl6c/Pz2o1utH10LtpGTrmrhT2DLnw
         cP9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798579868; x=1799184668;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KQsDtNoT6lFilWNMfoRdKO5dWQkCbD5S45WmQmjt30o=;
        b=PzEaOb/eF02JxoFZPtth79/BsouQKlF7VHd7+K09VU7cLZHPM/OUyOtZ2ygvYBmvnY
         tsrqWbIG0BSnONB494WMQTqgr26BooFbwbR1I5Fjdce59WspoV3mWEA+3FuKRCglXBUd
         P/STMwEQkagalNgVweMSRUZCfDyPaHgfAQ/MhRv91pq3ZYyg78pAvOPY86MPTUrXMBSf
         GuAYvq10UVv75G0DhjVXMvcrO/izSlMyOK/ZtS3fvJKRCgXDdVCzycOhvAy6Dla5ZJNA
         0UTD8UHhsI77xK/8yIVgnNmdkqaIFpPbJgpdL+aCrxRhW12S2vxOu5FXRED4XBCrZ3aw
         2E9Q==
X-Forwarded-Encrypted: i=1; AL+hErHt8tX5IJmNMPycRgqj9VTfFEwxohOodbBGAhiTuRFdtCSuZqqjX8KExPYVCX4vpjAkd6wVVvoxbXRvF7iyfQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG6SAV1AwiKAb66PKFggiA5JICVp/B0rGHtvePucZ8HB7XrON5w
	LjG4zi3pDS+OmALrGydtZmiYsvEmsdkhVNXbUKZg85P06foT55O7SLJN
X-Gm-Gg: AZFdTZcsGQWnQ2Xqq+1fu1TnV8fB5OCn4FZ54Dff8MUpctLIn5D9x8rlG9/38CE1I2p
	6orpsHc1F1sybEqOa08pv9lPg/G/LUwtGOBD0quCxweD+4bBbT9pKCWjUPUlmeOd5TQnalfEbp1
	W6dmaczRZr9wlDOsMSZPQOeOzA0ztABb/DDcqKbKxOMYEhWsIIKPNArJ6f+VP+yNaMVf8wG7UOB
	qYWJ908vDGq2he3YfKB/nt1hn+nsTbdor3J/VdrSNyaEdVNjbV/hThTkebtSy8g3rCCSi/EiysH
	jJLQQpAB5jn8tRdy1YH/HcLvqWEQSHqqUvjl9+1eYcOO5Hjlfr/BLLhJ+qkvGZ3Sp6Go9MShpwa
	ZrKuy9E5WW1uvg4iMvD9MwrHL5R9kntgI6FJ5800A8+VYsUNSKQOt0AIBIl4/d+gKzNSi+Fwix6
	V+wGObmweIhH4wIqcXN+XJRowSikDfLXTtF+tS1jlTKiv0Il3PcfzsMi9A35gZHxhEdIq2k5zNy
	Kpxk84IcA0epSv/H+IVEsQ24UjfYQHw1jOg+jWJxOrugAwp3LTAulRYXTzZoDwxUDdyQASzORzp
	VngVEEJKq3AowgqgZivwxYKMVr3+0tZ7S38XpjRAFAoo5cZOrGhXiyu2bAWbZjSemO2pGJgcwuL
	cNJZQzGk/1BabaJk+9jViyqxcv6scjYUdhO27+7qVyRL3Q4RBzNHpPwAp8Ahrv5nbDdm5jgjhUI
	e+ytZJJUbIW5VG
X-Received: by 2002:a05:6830:264c:b0:866:6b2d:67a9 with SMTP id 46e09a7af769-86684080f2cmr20847644a34.28.1798579868205;
        Tue, 29 Dec 2026 13:31:08 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab7besm31028130a34.5.2026.12.29.13.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:31:07 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Joonho Lee <mynameisjune111@gmail.com>,
	linux-sound@vger.kernel.org,
	virtualization@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] ALSA: virtio: Keep query and TLV buffers alive until completion
Date: Tue, 29 Dec 2026 21:30:53 +0000
Message-ID: <20261229213102.319572-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

An interrupted or timed-out control request can remain queued after
its caller returns. The caller can then free a query or TLV buffer
while the device can still access it.

Keep those buffers with the control message and hold a reference
through reply copyout.

Fixes: 9d45e514da88 ("ALSA: virtio: handling control messages")
Fixes: d6568e3de42d ("ALSA: virtio: add support for audio controls")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run the reproduction test.

Tested on sound.git for-next e98de5351ed1 (x86_64), QEMU with KVM and
virtio-sound-pci:
- make W=1 sound/virtio/: no warnings.

The stale write comes from the device, which KASAN does not see, so the
reproduction used a kernel without KASAN booted with slub_debug=FZPU,
then /sys/kernel/slab/*/validate. Test-only changes, not part of this
patch: QEMU got one control element with a readable TLV (QEMU has no
virtio-snd controls) and a delay before it answers control requests;
the kernel got a sleep before the reset in virtsnd_remove(), used only
in the PCM_INFO case to widen the window between the free and the
reset.

- A 6000-byte TLV read that times out (msg_timeout_ms=200, reply after
  500 ms) or is interrupted by a signal. Without the patch, 6/6 runs:
    [Poison overwritten] 0xffff8b5e82772000-0xffff8b5e8277376f @offset=8192. First byte 0x1 instead of 0x6b
    Freed in virtsnd_kctl_tlv_op+0xbd/0x1d0 age=4076 cpu=1 pid=76
  With the patch, no reports in 6/6, and a TLV read that completes
  still returns the device's data.
- A PCM_INFO query that times out at probe (reply after 1500 ms,
  2 s sleep before the reset). Without the patch, 3/3 runs:
    [Poison overwritten] 0xffff89e7023b9a00-0xffff89e7023b9b3f @offset=6656. First byte 0x0 instead of 0x6b
    Freed in virtsnd_pcm_parse_cfg+0x3e3/0x4e0 age=2051 cpu=0 pid=1
  With the patch, no reports in 3/3.
- The same three cases on a KASAN kernel with the patch: no reports.

 sound/virtio/virtio_ctl_msg.c | 31 ++++++++++++++++++++++++++++---
 sound/virtio/virtio_ctl_msg.h |  2 ++
 sound/virtio/virtio_kctl.c    |  6 +++---
 3 files changed, 33 insertions(+), 6 deletions(-)

diff --git a/sound/virtio/virtio_ctl_msg.c b/sound/virtio/virtio_ctl_msg.c
index 6433c870f271..1ad47ca65697 100644
--- a/sound/virtio/virtio_ctl_msg.c
+++ b/sound/virtio/virtio_ctl_msg.c
@@ -15,6 +15,7 @@
  * @list: Pending message list entry.
  * @notify: Request completed notification.
  * @ref_count: Reference count used to manage a message lifetime.
+ * @payload: Optional buffer owned by the message.
  */
 struct virtio_snd_msg {
 	struct scatterlist sg_request;
@@ -22,6 +23,7 @@ struct virtio_snd_msg {
 	struct list_head list;
 	struct completion notify;
 	refcount_t ref_count;
+	void *payload;
 };
 
 /**
@@ -45,8 +47,10 @@ void virtsnd_ctl_msg_ref(struct virtio_snd_msg *msg)
  */
 void virtsnd_ctl_msg_unref(struct virtio_snd_msg *msg)
 {
-	if (refcount_dec_and_test(&msg->ref_count))
+	if (refcount_dec_and_test(&msg->ref_count)) {
+		kfree(msg->payload);
 		kfree(msg);
+	}
 }
 
 /**
@@ -106,6 +110,14 @@ struct virtio_snd_msg *virtsnd_ctl_msg_alloc(size_t request_size,
 	return msg;
 }
 
+/* Give the unqueued message a payload that lives until its final put. */
+void *virtsnd_ctl_msg_alloc_payload(struct virtio_snd_msg *msg, size_t size)
+{
+	msg->payload = kzalloc(size, GFP_KERNEL);
+
+	return msg->payload;
+}
+
 /**
  * virtsnd_ctl_msg_send() - Send a control message.
  * @snd: VirtIO sound device.
@@ -261,21 +273,34 @@ int virtsnd_ctl_query_info(struct virtio_snd *snd, int command, int start_id,
 	struct virtio_snd_msg *msg;
 	struct virtio_snd_query_info *query;
 	struct scatterlist sg;
+	size_t length = count * size;
+	int rc;
 
 	msg = virtsnd_ctl_msg_alloc(sizeof(*query),
 				    sizeof(struct virtio_snd_hdr), GFP_KERNEL);
 	if (!msg)
 		return -ENOMEM;
 
+	if (!virtsnd_ctl_msg_alloc_payload(msg, length)) {
+		virtsnd_ctl_msg_unref(msg);
+		return -ENOMEM;
+	}
+
 	query = virtsnd_ctl_msg_request(msg);
 	query->hdr.code = cpu_to_le32(command);
 	query->start_id = cpu_to_le32(start_id);
 	query->count = cpu_to_le32(count);
 	query->size = cpu_to_le32(size);
 
-	sg_init_one(&sg, info, count * size);
+	sg_init_one(&sg, msg->payload, length);
 
-	return virtsnd_ctl_msg_send(snd, msg, NULL, &sg, false);
+	virtsnd_ctl_msg_ref(msg);
+	rc = virtsnd_ctl_msg_send(snd, msg, NULL, &sg, false);
+	if (!rc)
+		memcpy(info, msg->payload, length);
+	virtsnd_ctl_msg_unref(msg);
+
+	return rc;
 }
 
 /**
diff --git a/sound/virtio/virtio_ctl_msg.h b/sound/virtio/virtio_ctl_msg.h
index 7f4db044f28e..ff1018c6a8ce 100644
--- a/sound/virtio/virtio_ctl_msg.h
+++ b/sound/virtio/virtio_ctl_msg.h
@@ -23,6 +23,8 @@ void *virtsnd_ctl_msg_response(struct virtio_snd_msg *msg);
 struct virtio_snd_msg *virtsnd_ctl_msg_alloc(size_t request_size,
 					     size_t response_size, gfp_t gfp);
 
+void *virtsnd_ctl_msg_alloc_payload(struct virtio_snd_msg *msg, size_t size);
+
 int virtsnd_ctl_msg_send(struct virtio_snd *snd, struct virtio_snd_msg *msg,
 			 struct scatterlist *out_sgs,
 			 struct scatterlist *in_sgs, bool nowait);
diff --git a/sound/virtio/virtio_kctl.c b/sound/virtio/virtio_kctl.c
index ed8031b91eab..9458e06040cc 100644
--- a/sound/virtio/virtio_kctl.c
+++ b/sound/virtio/virtio_kctl.c
@@ -297,7 +297,7 @@ static int virtsnd_kctl_tlv_op(struct snd_kcontrol *kcontrol, int op_flag,
 	if (!msg)
 		return -ENOMEM;
 
-	tlv = kzalloc(size, GFP_KERNEL);
+	tlv = virtsnd_ctl_msg_alloc_payload(msg, size);
 	if (!tlv) {
 		rc = -ENOMEM;
 		goto on_msg_unref;
@@ -312,11 +312,13 @@ static int virtsnd_kctl_tlv_op(struct snd_kcontrol *kcontrol, int op_flag,
 	case SNDRV_CTL_TLV_OP_READ:
 		hdr->hdr.code = cpu_to_le32(VIRTIO_SND_R_CTL_TLV_READ);
 
+		virtsnd_ctl_msg_ref(msg);
 		rc = virtsnd_ctl_msg_send(snd, msg, NULL, &sg, false);
 		if (!rc) {
 			if (copy_to_user(utlv, tlv, size))
 				rc = -EFAULT;
 		}
+		virtsnd_ctl_msg_unref(msg);
 
 		break;
 	case SNDRV_CTL_TLV_OP_WRITE:
@@ -341,12 +343,10 @@ static int virtsnd_kctl_tlv_op(struct snd_kcontrol *kcontrol, int op_flag,
 		WARN_ON(1);
 		goto on_msg_unref;
 	}
-	kfree(tlv);
 	return rc;
 
 on_msg_unref:
 	virtsnd_ctl_msg_unref(msg);
-	kfree(tlv);
 
 	return rc;
 }

base-commit: e98de5351ed1f153c653cd434b09554201607764
-- 
2.56.1

