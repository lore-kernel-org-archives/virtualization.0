Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709701;
	b=pTSLv19uJaVvREtPEu6PCPzmyFNYdqdLJbp+wm6+vPIY8imFf6XQAit4p1vc0advJpTU
	 BRcE8Jo3QejSDnTDULwdw8d9HgV2OWt17FZ3kNAxWMGplTPuw1RAuFYirElxPCljrJHqf
	 tIW4WyGeSeS1U/kgV/teQCFs2mYWH+Zl7s0YPYlPFXk1fuTdc343866ixdWGZLemeCIaq
	 hGFoutO8V7fNW2R5vuQoBgv5AofHi/2jn8lvLZJhUnHYfR0a3Wh8rjXi+DxD/pTZRJ7+9
	 kijo5KRNEXYmYMrxLPY9Sbf06G28RsxV4m6ZYXSHp7b426HDM7ghbnCwSezEhMPrfjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+3WeqdxLixUeuNEHVhdka3CFqriJRG5v32Zy7qt0VpA=;
	b=Mv4X5MQPsKhmSGTxYB7GrHE5HGzmPJenziUha7RYGD1Q4BF/f9Eh3ntrVsW0w/qIP7jO
	 cBEaCXAXHe/8QcJp8v84hY2xASyJQy6qarwwf79PXk+zyDqrRwuCDkBcwKSpZ3u9JhmlV
	 EYfRw5NqQ5xMvoJsqK6m0/KP4wNlomfgl64BhBPxG1ddwjR8fIggx3c/Wx7xBt4r4lM0E
	 6yU+Xf6gktZwHJtne39tATC9POhyqFacQ71bbwv/LHqJEheEZpSbnHowJ2ontNJxedb9e
	 EYXYBOxGEXGkH40zyEh/BLVI4SEFKptzwHZW3NdDrCOtvcE0/0Hh3wHdsR/KJq/ZMNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z5Nbin/x";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDABE606A684
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 09:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDABE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5Nbin/x
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso4358466f8f.0
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 01:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709699; x=1799314499; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3WeqdxLixUeuNEHVhdka3CFqriJRG5v32Zy7qt0VpA=;
        b=Z5Nbin/xgRxp2PFPD2+G9bMcZ4ZiTB8n9qteiO0756OyDiXCAjv5AVdTWbMxqeMQnc
         wlc96MNJmH1r9HZNPARbmJnE9sON05BMw3iJZjRHhlnIAuFebpM1f+3gWPzZEV/934Aw
         m7hwaEECe37ZPEQMC7AEQZ1Vm1QB5PtBHgXsy5GRCUpsn4JJQ/ZTf/BRkWhjv3fBFyC0
         kTIzgkaoVH3cb3ppPYKhCBs1eM67aZgC0ap5lqAMb42GU6eimc/QiwyByUMQFHG8t7js
         fD0b9Ci9ZtgfAHgmCHXilOLW1xPjV3e/E9IWEKIe2Csv9CZU00WcuvJZIsJpcOfR7Woe
         At6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709699; x=1799314499;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+3WeqdxLixUeuNEHVhdka3CFqriJRG5v32Zy7qt0VpA=;
        b=wjE90ANe/pe64uF9K9s03F3hPvOBEwzeaBF4fZPIFx9JQMwgNtin4haFoykfl7HkTR
         sjeZKJpDYHhcAbLdBEAEm85xH46GAuOKGTRJk1VucLfASAUgzoDSw3chaVZvRp73Mg9N
         Ae8txpZuI8yZSRjIG7VX4kCiZ8UD+TKAQIGFRpRuY49uLaFqOfhP16j7W0hRHXQtIxwY
         LZ2bV2zVUaGCgM5C+TozObTIw7CVw251ubEwFcJYFCc/MA6XFjB1+wzOWEfb2O+qqAHu
         PWzXhWjIO4vh83xEhqL8Tq7RCEKXpJ/ltN51wkSuC5+Cy7iwTcUfgPkB0zROXniUnV4f
         L9Fg==
X-Forwarded-Encrypted: i=1; AL+hErFiu08WOH0YExtAONPc8gXYaJG+Q5qpd/WOqghWKEa2HnYXE4aQjW7LaMGiudRtxGhM1Nz6UZBdhk2jz8D2+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGYT0ugkxEA7N2UUTbl5gCdVZc1r180XuMufHU+4dnNcGoe4UrO
	Cn8xkznKnYaPo6dM3ViLm8BRc+k6JBfcOKmKlQDcA+ealVdy5+xVSKPh
X-Gm-Gg: AZFdTZccsE1u08zMhJC0F3icwmtmlU78gLEVSymY1H43/fg5ECcuFhSasB5IocmKyAY
	6QCSguzjbwpvfdfAuM5p+jfzekwvWNNR3Zn1e5O8GVqO7+swYMh7gDkjo7DtvgUDQlZJ9//bRoe
	17xkzygFo6m3kC1W59YhGiJYSErB7KtdmHqPu2MOVCrtCZOmHrIcxRIxs6BxRB1klkLYbCuFtdV
	tut5rtGogn/3wi1YJGpbzCClyICBcdX2TLx/nsZ4gOYUvF720k0S6s0gpZprcjUVuPPy2B0rEwW
	f8jjYJuPzZ8UgnWJTjh3pELZ0hCuzUH7wvReV4c1pKr9i/DHihKowXbWrOvpasWiWepsEbrFUE5
	KWzqaVUDfOlT38EZuf1bY9VFvY9EDlq9XwQgZN8fIyL9UzqfqO0xQzRkx2/kpOC9AcPvMuAUV3B
	YNe9JeLXoVQAEKP5qF1xbXAAxNlh4K6lJfObpb5dpsQKMOYqG06cDNV9WBqdDpZAMKcx2iI83/6
	XSlYPqD9qOC1shEw+15QvlJUxpvF/edW+u0PcV2GUfSmDEvnE8IQiVXagLkSQPYrmcyAt+h6YpL
	2jMDud1LodaRK4rEaYhsEo77u7f9htc5J6NKoFAe1IrkuVLdNRyu61XBNWavEUg+dWMAYQ==
X-Received: by 2002:a05:6000:2584:b0:4f1:4ed6:ece4 with SMTP id ffacd0b85a97d-4f14ed6ed7fmr28633845f8f.13.1798709698949;
        Thu, 31 Dec 2026 01:34:58 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm74337060f8f.23.2026.12.31.01.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:34:58 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH v3] vhost_net: do not busy poll a virtqueue without a backend
Date: Thu, 31 Dec 2026 12:31:20 +0300
Message-ID: <20261231093431.296805-1-omermetekaya0@gmail.com>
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
virtqueue without checking that its ring can be used. When polling from
the RX path it also reads the avail ring of the TX virtqueue.

The ring addresses are only validated when a backend is set, so vhost can
access a ring that is not in use or was never validated. A backend alone
is not enough either: VHOST_SET_FEATURES can clear the ring addresses when
VIRTIO_F_ACCESS_PLATFORM changes, and with an IOTLB the metadata has to be
prefetched first, as handle_rx() and handle_tx() do for their own ring.

Leave the paired virtqueue alone in these cases and keep polling the
active one.

Found by Sashiko. Tested in QEMU, 30 runs each:

- backend on one queue only, both directions: used->flags of the idle ring
  is overwritten in all runs without this patch and in none with it
- both backends set, ring addresses of the RX queue cleared by enabling
  VIRTIO_F_ACCESS_PLATFORM: GIOVA 0 is overwritten in all runs without
  this patch and in none with it

Busy polling of the active queue still works in all cases.

Fixes: 030881372460 ("vhost_net: basic polling support")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v3:
- Also check vq_meta_prefetch() on the paired virtqueue, and do not read
  its avail ring in either direction if it is not usable

 drivers/vhost/net.c |   18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f..cc92391525 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	unsigned long endtime;
 	struct socket *sock;
 	struct vhost_virtqueue *vq = poll_rx ? tvq : rvq;
+	bool ring_ok;
 
 	/* Try to hold the vq mutex of the paired virtqueue. We can't
 	 * use mutex_lock() here since we could not guarantee a
@@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	if (!mutex_trylock(&vq->mutex))
 		return;
 
-	vhost_disable_notify(&net->dev, vq);
+	/* The paired ring may have no backend, or its addresses may have been
+	 * invalidated. Only poll the active virtqueue then.
+	 */
+	ring_ok = vhost_vq_get_backend(vq) && vq_meta_prefetch(vq);
+	if (ring_ok)
+		vhost_disable_notify(&net->dev, vq);
 	sock = vhost_vq_get_backend(rvq);
 
 	busyloop_timeout = poll_rx ? rvq->busyloop_timeout:
@@ -581,9 +587,10 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 			break;
 		}
 
-		if ((sock_has_rx_data(sock) &&
+		if (((poll_rx || ring_ok) && sock_has_rx_data(sock) &&
 		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
-		    !vhost_vq_avail_empty(&net->dev, tvq))
+		    ((!poll_rx || ring_ok) &&
+		     !vhost_vq_avail_empty(&net->dev, tvq)))
 			break;
 
 		cpu_relax();
@@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 
 	migrate_enable();
 
+	if (!ring_ok)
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
