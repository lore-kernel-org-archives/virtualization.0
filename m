Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082955;
	b=nPVw5Tc+kNca5y1homl4o5DhwBb8BHhxiwh8jaX3ZMI7Mqi5Ha48ofYln/PJdpBFcRgU
	 4fFWYQPVGp7j39Ko1z1m1kecK/HGSMYDvvIaJ+gx0LQuqt3OFpaAeXy+kcp2FjCkcjDZb
	 8hYkNbylIfhNwPMSq9EUFptltNYV00vF4p8wZW7pVYST7wFAeMk6VZSvkV/u6w+RskJmd
	 1JERxbg3/ZHyj+WjQFW/hA85e5h97r+ZNWdQbZqjU1DbB+hFtVTqA1/v76CC49Aya165F
	 8OHwm9oTiZRBGUZ6+sUWT0hadYqcNkT70hYNN388R9XrJVzk23lUNh9R6fsjwOGYa4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082955;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uZCqTR9D30+tpKHGc3gpHMRLm4nko/Ss2raMbPaXXuc=;
	b=3Wi3CJB0YFE6x+4p/kPlQ9OnwVOCok9V2+ofT7a+n4Ofa6IH0XARGIrrakftEsueARMX
	 Y5sE6RUCkO2lG0NdmjypCbUGP5gQi9VRMerdT0bXRQDpRnhqwT/0QoF+hxSTsYuFhu04/
	 Ag2NB1a+KAoSvvLUwnQ0vzzk8u+eo7WMdxLWSOt86BsgC/MIrQgt3KvVMmh8SURIceC+O
	 9RDjsg5t06weG4cbD0l3ypArSTa9IOlaAoBNufsLBNJQiUZOxcZHJLzIHAx1zrBV5Op0D
	 LJC1EzjxDH87jFWcuVVxgn7n8h41Ug7Sk9ZWyIlIJZ0Kd8zNBYsmlxegAKEqAHdbDvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSarg71u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81ABC606A682;
	Sat, 12 Dec 2026 13:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSarg71u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082955;
	b=XiS+hRhiBNHYvNI5lBJBWUGTtmKz/7B9/pJp27jPTj6KkO5yS9aV9d9jd+Aj6bNGqanw
	 Rqp9vjdsJzwIH80ZhrgJFsp2j23R7PVcPyT6aTvIvwB7+K7yVuKehOB7bJdPDaSwATHBC
	 KpwMyNcHqGQmo3RDm3MvooH4UA6FXgyIwN5nEMB4jLkIT8knQpVuwxfEtka31P3gliy+S
	 4NeXFITL5LLhbieM6ytAnjOcDoEpeH85cpjiCyd+mXRRmCZmmYmuoWQvGvcKA+m+y4etU
	 lj4T5JfobAELTOC8/2NKVOhgNvbxnNGXLGtpCxGY8UjCW7gMnHwoqrHqRI22QCqkGXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082955;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uZCqTR9D30+tpKHGc3gpHMRLm4nko/Ss2raMbPaXXuc=;
	b=TCICheRcd22denpAFF6OELDocus7l5iFT+S6NfwCbrGSFL9GggvA3rfkNJu+7MWz4cC7
	 RqohPy5U6PPylQyj67k6QOwP9aJGvXw439Hp/QS8sG04yA0IxBYVWErocRs3oQMe1wYnw
	 rDniB1Opl/5vwILw6Rpioynx8qlCcp+FAj345vqUAMQqbusTt2zy7O2ijOTPcF708GldD
	 BlTS1Aml/N5LuMORUGGSbZ7bCGbWei+jSbVBXbojRSNpiAXt/J58rL/Lv+tNC0vuND8Ex
	 UcKEkhWHZtgfBX8u7yZJQiMoyL1NhJ8I+ANyR0BAbbE0FfNlNHu8GnQ3TltubVF9CmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 99A451F01564;
	Sat, 12 Dec 2026 13:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082955;
	bh=uZCqTR9D30+tpKHGc3gpHMRLm4nko/Ss2raMbPaXXuc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FSarg71uCdbZ9Krs1KzKBS9vEU9e1wRzFC1oplkardws/RWyDZ04InML4DhwoSWOP
	 90hKHVcWZzTpxjhxTbuI5XM9EdftqciYusxvbNv3NiNQ7av/Seqw5EhSP4gQZbi8Tr
	 Z/yCvy4owafT9C/2P9oayUJZAzLiJ6vlBZy/2INKY0YBthxsh/G/YhEjwR2nqoAnfz
	 vPaIVQ4wOnEjPG6s2xfR8wRBPf8msG4kaCGscETb01IFtL8bJ3JMzLNLcxWGzKco2A
	 wKiXQ+HndxA3qKTXfRsPWJL/T5aDi79yclS6K02gCmPolWWiGVRIcRg4cmfzxHXk/G
	 qNbDfYiZiyInw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 03E0852EC3;
	Sat, 12 Dec 2026 13:42:33 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 22:42:18 +0900
Subject: [PATCH v35 09/16] ALSA: virtio: bound control message timeouts
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-fix-virtio-snd-recovery-final-v35-9-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
To: linux-sound@vger.kernel.org, 
 Anton Yakovlev <anton.yakovlev@opensynergy.com>, 
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Cc: tiwai@suse.com, perex@perex.cz, mst@redhat.com, 
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 linux-doc@vger.kernel.org, Takashi Iwai <tiwai@suse.de>, 
 Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082948; l=2192;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=pe4uAKQQ5J8lxL72z+DUh2zjt8/KV0WD0GTI1cpfeBM=;
 b=EEQv/Ph/6IZiINfd9A9gb0FWWSvhbBYqRv6lzNxMpfptk8NO32IEhp4BKl/SBCxRINvPfEO87
 pVKmbxFh+W9AT5qQO5O9eZ6bB/LeCT6W9gLUBZTXgjwsR6bPmIvR8cb
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

Clamp msg_timeout_ms before passing it to msecs_to_jiffies(), where values
above INT_MAX can become an infinite wait. Store the timeout and
wait result in the types returned by the kernel APIs.

Control waits retain their existing signal behavior at this stage.

Fixes: 9d45e514da88 ("ALSA: virtio: handling control messages")
Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 sound/virtio/virtio_card.h    | 8 ++++++++
 sound/virtio/virtio_ctl_msg.c | 4 ++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/sound/virtio/virtio_card.h b/sound/virtio/virtio_card.h
index a733fa684..a91dbb926 100644
--- a/sound/virtio/virtio_card.h
+++ b/sound/virtio/virtio_card.h
@@ -86,6 +86,14 @@ struct virtio_snd {
 /* Message completion timeout in milliseconds (module parameter). */
 extern u32 virtsnd_msg_timeout_ms;
 
+/* msecs_to_jiffies() interprets values above INT_MAX as infinite. */
+static inline unsigned long virtsnd_control_timeout(void)
+{
+	return msecs_to_jiffies(clamp_t(u32, READ_ONCE(virtsnd_msg_timeout_ms),
+				       1, INT_MAX));
+}
+
+
 static inline struct virtio_snd_queue *
 virtsnd_control_queue(struct virtio_snd *snd)
 {
diff --git a/sound/virtio/virtio_ctl_msg.c b/sound/virtio/virtio_ctl_msg.c
index 07df43f92..6a1d036ee 100644
--- a/sound/virtio/virtio_ctl_msg.c
+++ b/sound/virtio/virtio_ctl_msg.c
@@ -265,7 +265,7 @@ int virtsnd_ctl_msg_send(struct virtio_snd *snd, struct virtio_snd_msg *msg,
 {
 	struct virtio_device *vdev = snd->vdev;
 	struct virtio_snd_queue *queue = virtsnd_control_queue(snd);
-	unsigned int js = msecs_to_jiffies(virtsnd_msg_timeout_ms);
+	unsigned long js = virtsnd_control_timeout();
 	struct virtio_snd_hdr *request = virtsnd_ctl_msg_request(msg);
 	struct virtio_snd_hdr *response = virtsnd_ctl_msg_response(msg);
 	unsigned int nouts = 0;
@@ -273,7 +273,7 @@ int virtsnd_ctl_msg_send(struct virtio_snd *snd, struct virtio_snd_msg *msg,
 	struct scatterlist *psgs[4];
 	bool notify = false;
 	unsigned long flags;
-	int rc;
+	long rc;
 
 	virtsnd_ctl_msg_ref(msg);
 	/* This reference stays with the queue until completion or teardown. */

-- 
Git-157)


