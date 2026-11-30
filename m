Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042678;
	b=yuS70dq44uoTlmW2bv/kiKBWJNpgKeZe2Zh6uWXQfRsMJ2/W+BqG0MR9BPLIpAgFocHk
	 jBgzXJ8hH2Ad9x0lMSarA5vbkjkPetX71AlMtITuVp11E9MSqEj8rcxeGwee5OhPa7OTQ
	 0lnJpQI/AJh1kRNHlBRCc8+jfML+Z9sIQWRdarFMnZGmh0vss/5GgtcR9IjqB/mwil6qt
	 XynEX6rqumgtCTvGojGYSkuTe6tQxtEm8q1NidY8cAK/9pkqJPgZfa1L4PYXaeXrw7VjR
	 D6aZlFCrEGgB8xJKtWwV1qnX6EOLWkZOr0pHXpwBYmFPESvTK1K1BNkKLv3a1ET2hpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OywimRx4B4+0lug5dNoYMKqYffDYXd/AM6MYslcLV9s=;
	b=nE0EzmXgtWX7WCUpMal/lI+gzGEo1rwm0yiiT6us0MuNVHSG+Ec/ak1XHyuAPrD2mmdm
	 +7MZcl/l49eol6ucjntvAWBfk65MlfbVtOxWzzkI4CzKeudwNKdu5gox4r9aDZYoCURhp
	 ydibeJSskoLttgGYMDp/vPuxrDr2RBWqK1vfNmjB4qkQlHkksqdX2ZVwo36gSaIG2jmWz
	 NNgXKHpME5fY2ebb5OpyPTywHVkRuWWRl+OzAV/t4XxJdQpdJR84+ReDYg5y/yhu5WCMj
	 RdgVXRMqQSjyZmGhT+B3JsqFhg8g48d5jTzUAp+KxGHbTB21SIgyEp9Su8DuHaP7vqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dfq4CDtk;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813B8606A320
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 12:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813B8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dfq4CDtk
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso4550442f8f.1
        for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 04:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796042676; x=1796647476; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OywimRx4B4+0lug5dNoYMKqYffDYXd/AM6MYslcLV9s=;
        b=Dfq4CDtkuoJK4QEIWW6eZOtv+1O0AYKK+utrNZFkTtt7WWXClkzzZa1iysZcGAL6UD
         KjAE0SI5XgxI31DQ08nDdZJk18wgh6CmV/NHvIjwfGEFFqCxLvS9GD9J8OjMRI0MDpGj
         +awf53wrJ2AnEwcz/fpqpCTeIy7vaQZxUV7QhaQZF/NJCDy+62tNil0Vgc/1qpw/u+b8
         MveOUGJX4c3owWOGRZ0MAGJPueO5EOUBNtf1iwpLlqTCDbcxORT5zdgodpEneyVBALYW
         LSU85Z8cpYMWYV2H2PgHfEXi7+8cOimDMqiu7D3nPKikdaiUpxc8XlEmX9ent+Z4eNSK
         wQgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042676; x=1796647476;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OywimRx4B4+0lug5dNoYMKqYffDYXd/AM6MYslcLV9s=;
        b=OCEbiUVXHiM4jULAF5WROasuTgHrqFhkmK0OsLZlBazGa5cAiGUusQ2n2+o9NlqlA9
         /k70G80ymX20LkuZPVaT9zm+xgJLe195ukjDaaMRZezYHZg07Y6ImF6WO02zno6VUfZf
         u2wmZN3qbXoe21PhGymMNPHiduz/v7n8FIkvhWWt+EfZgXNh+SYLFD0mS8xBpeeJ6yav
         UHDHct8m2ZyG+y6rv1tbk/R5N36QjyqdOdmr2N93s9iFYQzraClg7atWywsQgE++nYRb
         vQGnFHvaM+eVzbzMCO6yEzVDXOnqUrLDGKjzZSYTi9l6MtiSlkb+IM8x+B/M5Kn+u60z
         U5zw==
X-Forwarded-Encrypted: i=1; AL+hErHvM57hHDgifvb3CK9BSizoVxZcUalsnvdSLlG/TPpBac5/c6h1ziNJnch0eBgw3AlIUZojhfHqZhoo9kKZhQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8m4tJq4qNp+kLXv9mioSupFPXPRpM5lsCrJlm/ae7Ls6UeDLHl
	hzPe7p3qjmaVAGqfjtbxFiUauxcyJrobBpUc4grcgK/92f2tl+5pEuHL
X-Gm-Gg: AZFdTZeDW/VgS+y52e+nrhATy7a1gGFE5SrXzDnXlp91uOXSP/n7FOXp4S0+zGbIBmv
	YlCowZUW34nMi82ZnWSfdvfLt0WtP9535c8PAV8ler8wWMmBwFv9C3GTRL6zDfgyOn57pDlyDYI
	KTciNauAMpogdedIkAAxcALYajZhXq0AqsjOtShNxZ2mY+y6VMBTWQhNK/7CUxkt/MiejWM+tUr
	bowJAfcaXAzLoLuNqH8IFoBOCfYplWFHUr0jcdW1R5yLxPa6W4ds6VDhWr/ONxyR2c4bAW/EiT5
	8SKaTH8aPRs6RZmRokC0BH9HPrwHMSlWoaV6kujhz68w2/B9qhXodQX2oOocxdt0i9NBoTBplUs
	BsLpyQ5oUR8QdeHUTfuJoXNsQ3xdmQMFR5BkPW2RX8n7Iovc6JzqJoBgc8B8ID8v2qTcGomCRHM
	XhxWz+9kMcUT3cMB/m6jtfzukLRuKfJlg1WSkIxqupmlrqqUUdabqTxwp/bQRd4v7COhjNE66Q6
	BJzc7zIPy89CGR8Zgu+zoMRD8cKf3JoSW/+R74RwBuJ0UFucK9lkKsq+wbMhNoMeS/y1VgOBWKf
	AN0SWuY1fYGNFJpk3O00TuRwd72r7KUM
X-Received: by 2002:a05:6000:1acc:b0:4c8:135e:b43c with SMTP id ffacd0b85a97d-4c8135eb4bdmr2705586f8f.6.1796042675701;
        Mon, 30 Nov 2026 04:44:35 -0800 (PST)
Received: from NULL.Home ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm62120237f8f.6.2026.11.30.04.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:44:35 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: virtio: report device xruns from the pointer callbacks
Date: Mon, 30 Nov 2026 12:44:33 +0000
Message-ID: <20261130124434.474178-1-ericcurtin17@gmail.com>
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

The pointer callbacks stopped checking xfer_xrun when the ack callback
was introduced, so an xrun event from the device was never reported.
Return SNDRV_PCM_POS_XRUN when it is set.

Fixes: fe981e67568c ("ALSA: virtio: use ack callback")
Signed-off-by: Eric Curtin <ericcurtin17@gmail.com>
---
Written with LLM assistance; reviewed by me. Not tested with a device that
sends xrun events.

 sound/virtio/virtio_pcm_ops.c | 30 ++++++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
index 1091100a4c98..a4b944a8a484 100644
--- a/sound/virtio/virtio_pcm_ops.c
+++ b/sound/virtio/virtio_pcm_ops.c
@@ -435,17 +435,26 @@ static int virtsnd_pcm_sync_stop(struct snd_pcm_substream *substream)
  *                         substream for playback.
  * @substream: Kernel ALSA substream.
  *
- * Context: Any context.
- * Return: Hardware position in frames inside [0 ... buffer_size) range.
+ * Context: Any context. Takes and releases the VirtIO substream spinlock.
+ * Return: Hardware position in frames inside [0 ... buffer_size) range, or
+ *         SNDRV_PCM_POS_XRUN if the device reported an xrun.
  */
 static snd_pcm_uframes_t
 virtsnd_pcm_pb_pointer(struct snd_pcm_substream *substream)
 {
 	struct virtio_pcm_substream *vss = snd_pcm_substream_chip(substream);
+	size_t hw_ptr;
+
+	scoped_guard(spinlock_irqsave, &vss->lock) {
+		if (vss->xfer_xrun)
+			return SNDRV_PCM_POS_XRUN;
+
+		hw_ptr = vss->hw_ptr;
+	}
 
 	return snd_pcm_indirect_playback_pointer(substream,
 		&vss->pcm_indirect,
-		vss->hw_ptr);
+		hw_ptr);
 }
 
 /**
@@ -453,17 +462,26 @@ virtsnd_pcm_pb_pointer(struct snd_pcm_substream *substream)
  *                         substream for capture.
  * @substream: Kernel ALSA substream.
  *
- * Context: Any context.
- * Return: Hardware position in frames inside [0 ... buffer_size) range.
+ * Context: Any context. Takes and releases the VirtIO substream spinlock.
+ * Return: Hardware position in frames inside [0 ... buffer_size) range, or
+ *         SNDRV_PCM_POS_XRUN if the device reported an xrun.
  */
 static snd_pcm_uframes_t
 virtsnd_pcm_cp_pointer(struct snd_pcm_substream *substream)
 {
 	struct virtio_pcm_substream *vss = snd_pcm_substream_chip(substream);
+	size_t hw_ptr;
+
+	scoped_guard(spinlock_irqsave, &vss->lock) {
+		if (vss->xfer_xrun)
+			return SNDRV_PCM_POS_XRUN;
+
+		hw_ptr = vss->hw_ptr;
+	}
 
 	return snd_pcm_indirect_capture_pointer(substream,
 		&vss->pcm_indirect,
-		vss->hw_ptr);
+		hw_ptr);
 }
 
 static void virtsnd_pcm_trans_copy(struct snd_pcm_substream *substream,
-- 
2.56.1

