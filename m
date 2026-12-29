Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566358;
	b=MQo7wMnSOTr1Mid/aYG53HcRgo5bjgluc3WGTbnWuCmkUu9gGxyqt40AFFhhx0FifFha
	 P22Ed2p9hKLVYVBejDQzdb32OT4tfKvx01KXNATIuo4yPObcGhyDtbUe5zHA5+dDtfnNw
	 3qPGkPPbsxwcmGDMmFb2E+QPs12h4foqwIh/IlivNBkexP5DZ8UX2KW9BppIOC7iAmarC
	 cat31/ROqoGLm1p/N+232CUMV3kl0BL647vyu8hsP/JxjezL2PBQGxkoFK7iKMaRuVmf5
	 FUDkK3OfIQdxHA+GWgdhS5dCQKoCQ7/zl0lqgWg1cmfhM27FJQUe0lK7m4C4HZ+dFGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WMR5JqyvyFOzIJMLzsroi2cwZxOv0fLnJ08jLNHIUHo=;
	b=rHTVLyvzWneiG8B5y7vcxDVGTfpcnWs3wpOH9dEbYh0HZfu/0leLZkHnEXlwwRGbJs/A
	 H8K3HM/7nTbX3t2lQ/VcRtNEb6nrSfFf8PvvlL2rzy9EjhPw6ZbqjijQB+T55+CAiQyJg
	 J/wa12N1rpyHeQ65TtDJUEU7G0Aw0AIHCS51NCxB4n4cGivuP66Pnry0+l2Ft7A6XDb+g
	 7RQwAM9mcouGZyJFmi5bF/Da3rhCSVMAdt13zGXgX6rpNWUz+LV5V5zGbBpcoLImSXF/A
	 NE3VDmw8YpqZjecRHiRZdpakolnUnmDJiqRtqAvoseftDVGYN/fIXkibNDtFB5xMnpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lo2TI7dA;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA87606A335
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 17:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA87606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lo2TI7dA
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efce28383aso3912345f8f.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 09:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566357; x=1799171157; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMR5JqyvyFOzIJMLzsroi2cwZxOv0fLnJ08jLNHIUHo=;
        b=lo2TI7dAXBaVZZljxaHK2ebAZRUT8K+UibVnTZNRRRpAOjdR2Jg52KrZZCNyIGCg7Z
         0wVOosY0stgtgi/8ya/85eubuDWKyZ9vgUWNjOSQk3ijQE7QhbNxs7MwV+ZxFVr5G/OE
         9eKeNysHZZDd1+5FCUDKCUWVAB49ArbKrOO+uG3VZU11Yg2zbc95KQEjwfzjs0IuEyFB
         xn3c7h8Hb85P4umQxKnDyGxw7SuqRYALef8Ow7t+K1SQMx3EEPzN4baWb5C/fPatyfVD
         IJstkcKPBjwdpiK7iqaYdbR4JEOK5wVdX21YExPlORBo5mRSpVP6KpmsbEx02fgQVsPP
         k5rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566357; x=1799171157;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WMR5JqyvyFOzIJMLzsroi2cwZxOv0fLnJ08jLNHIUHo=;
        b=Ds9Htx66ggjoqD+1LF2KcKf15PCCv8qHVjA8OGXlONOLivexRG1KpWVIgUaKFS41bu
         ofNMjk4LF9U1xUZahTyupS/TuCLeX3BvfDPa8O/wT6E7rWJna9EH2PIPl8mawLrOTm2W
         qedm5mtoWOIoh4SMPSaiF9qBjFGWaVGDUodkXu1CPDcsWxi6QsFmYmN15IrTNISf7NCR
         M2AcWwl4jjdpNW54EySocIBWz8LX1wNuZJqmq1TdDoeB8jfLPffmlSTx4bAvwCvzXYIM
         JhSCHf5lLw+cJgRBqIi1c+GXdyGeVsrFYOjAHtjxqBKPt/DA0I8njIBv7w4fWRDVv4Iz
         wkIg==
X-Forwarded-Encrypted: i=1; AL+hErEW6KiVEgnWCapR6roi2xInFsFP7SiT6lyR3ZPnRwPMFOEvBhcUsWOLtM7LKoewFsTwZwU/QiGew8081PTOng==@lists.linux.dev
X-Gm-Message-State: AB4q+uGke0K1pzrDypTfyGsvk3kfUvUP4AYm+YQCh/1qBeVocl5X22/H
	zxM40snc6vyNo9vEn2c/CON8dVBeDjb8KQpMrYVM+Gudx1pReSfJOXkPDZbMA7Cn
X-Gm-Gg: AZFdTZcB4Jpy95Ci4q28/9dCKrW+1Ye4odTH6rfhKWZwhCuLoRWe50aN5rHjY28Frl/
	zymGdESjJBaL51Q9RfkKUQ0yw7XH11UvGdc9VORNMLvit/ay7JxToTgkIi5/xCuRwi+95UIyvTQ
	ewxyQO3f9p/2k/muQw8v0vL6j9cXWyN43hB7KXspIIfcXWtf3Fu6mCfdNl3lX8qC/lwZRweqZ8/
	kpahlI/Te5GOOZYkCMKmCmkhPhe4TK0/fHfDxSecpntG8POOdtc3DPVESOS2U2juSv+xDOlJEM8
	T5oudbxjRRb83qi+JYTOvmpWIAO6Mu3CuhtqgmrIjVzJQoUSRSzAn+FQAnZU+bUtMuOINVWvgCW
	AaobfBkNhoxFVNGTQTK0JR3IRYQgIgfREC1KQWDx97C7evCH+Wm7ajBKpca2G2OLUR23GVwslPG
	/C6Vr9+36gLVVX0bnH51EWJARWQnBZ2D8C19oEyPIW8OPvZL5xhoCHr+bCJrBrnVpdNg5PyToa2
	w/QAQfDfiiguM73FgKdrLuQMEVdkXDYORux8BrALMPKFRslZfPSENp5MbkLGfSH/o7rTXsNPORx
	dYnWEtQ0Wm+Bndm9ACB+a1jq5QHiw2lfTpU44qJgvapHbmXW
X-Received: by 2002:a05:6000:240f:b0:4f1:5b83:6e2e with SMTP id ffacd0b85a97d-4f15b8370e1mr22112499f8f.6.1798566356547;
        Tue, 29 Dec 2026 09:45:56 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm50055262f8f.48.2026.12.29.09.45.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:45:56 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH v2] vhost_net: do not busy poll a virtqueue without a backend
Date: Tue, 29 Dec 2026 20:41:41 +0300
Message-ID: <20261229174537.576145-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vhost_net_busy_poll() disables and enables notifications on the paired
virtqueue without checking that it has a backend. When polling from the RX
path it also reads the avail ring of the TX virtqueue. The ring addresses
are only validated when a backend is set, so vhost can access a ring that
is not in use or was never validated.

Leave the paired virtqueue alone if it has no backend and keep polling the
active one.

Found by Sashiko. Tested in QEMU with a backend on
one queue only, in both directions. used->flags of the idle ring is
overwritten in 30 of 30 runs without this patch and in none with it. With
only a TX backend, busy polling still picks up a descriptor that was
queued without a kick.

Fixes: 030881372460 ("vhost_net: basic polling support")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v2:
- Keep polling the active virtqueue when the paired one has no backend,
  v1 returned early (Suggested by Jiaming Fan)

 drivers/vhost/net.c |   16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f..7c09dac23d 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	unsigned long endtime;
 	struct socket *sock;
 	struct vhost_virtqueue *vq = poll_rx ? tvq : rvq;
+	bool has_backend;
 
 	/* Try to hold the vq mutex of the paired virtqueue. We can't
 	 * use mutex_lock() here since we could not guarantee a
@@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	if (!mutex_trylock(&vq->mutex))
 		return;
 
-	vhost_disable_notify(&net->dev, vq);
+	/* The ring of the paired virtqueue is only validated when a backend
+	 * is attached. Without one, poll the active virtqueue alone.
+	 */
+	has_backend = vhost_vq_get_backend(vq);
+	if (has_backend)
+		vhost_disable_notify(&net->dev, vq);
 	sock = vhost_vq_get_backend(rvq);
 
 	busyloop_timeout = poll_rx ? rvq->busyloop_timeout:
@@ -583,7 +589,8 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 
 		if ((sock_has_rx_data(sock) &&
 		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
-		    !vhost_vq_avail_empty(&net->dev, tvq))
+		    ((!poll_rx || has_backend) &&
+		     !vhost_vq_avail_empty(&net->dev, tvq)))
 			break;
 
 		cpu_relax();
@@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 
 	migrate_enable();
 
+	if (!has_backend)
+		goto out;
+
 	if (poll_rx || sock_has_rx_data(sock))
 		vhost_net_busy_poll_try_queue(net, vq);
 	else if (!poll_rx) /* On tx here, sock has no rx data. */
 		vhost_enable_notify(&net->dev, rvq);
-
+out:
 	mutex_unlock(&vq->mutex);
 }
 
-- 
2.43.0
