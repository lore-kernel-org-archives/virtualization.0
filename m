Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024029;
	b=Pz/cFgs2SnPgVNrYoiCaWUaH1Q44JFjdiw6mk4YwTff7QMtwsRTzoRHpngWrVz5toCF4
	 OJpvJS3/022aaeFB8ZHhsgqr+aDQ/c2GEAh/a2q55042FdsePZEVg+ixWz5uF3XuJOSqc
	 KSnVz4FlUjB4Plon6HT3i9jOyVWOJuaU2wA+5EVyAn/V0x7+/GWIr8GSJ+HRpKd/oOXay
	 Y7Q3V9xDe8MgSzaDbHTVydYwijNGq4gF93thoo46KusAbzx+vm7f+IjPJ1V+cOMZTdek/
	 aVQzcv0zjvw4ydtoUD/48ffTdvyqXsP9HynbEvGKeS6xE4Kvs4Jl2oMYy4Gi/4a/cnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024029;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=N58h0fL73J3dRw3RKmttzKVkltw3FKkQewG6N/YWhd0=;
	b=XEKqiiLtjK0icj0PVT7JvqvvQKYG/M2K3MRPpfiCvKLrkY9elU1phdExhIAiWEDwosNW
	 Yb7DUJM9GxnxruuSz1XWkbBj9T876ZGms58cebDgv1py+lEIe1eKYJYen/KDe2BMWgWd0
	 DQCyLdRBX2+4lKGcbbU9nN+eb2YpQ/E9qingiQhK9XrJ8yVjlQc+pQe+WzzKKIm3IXsVV
	 9LC7nAbJO36AWTwvFyjEH4Le5prX0l/+Y+XlkFblVkUNDnfdRpYa/SLTviNFQFLaW6L1m
	 KPfmhGMt3NykYquY+y7qDZps/upULHpzjDK925p2969Wdvv43moK5iD9ozDTET8WFlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=10TEFtQg;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=UzU1a5CM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6F4606A33C
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6F4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=10TEFtQg;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=UzU1a5CM
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	 b=Nb3EpsbbsQRd9hTrF5wt+jsuA1I564hb3lL0S4GFKEPuSwLE3wWUgNkacUwA+cBr7FFblfMQEX
	  NLlizS9PS8vSP7tezStWslCISB16ZU4Jy2vikW+PumTj1Ii799z3BWsuSAH3dLLGZ+jIJC/eiI
	  xze5DwAgjxTVZ36jCUMAFT1gQUoYCMoNTHUjvshp5p3Or/7jnuSMZMcP0RwYO9h0Dp9RKV5iDB
	  0OPdENtLbklJ95GsyzdD/50XIAZ9+nvJylVdqOIifQCKQPU36L7G9pfbLo+J61d/dnPffgJY1v
	  Xo3PXJvTx9qH44ayzOIwcwaNLQrs3NzX/hQqgWrFx/7rrA==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	bh=b4MMRoXVDSZxQ40OIrZuBg8bqe2qX6eRMGcdMV6FbDo=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=nrJSe/zpccek0JzTGxWt8oaNPVagvVO//T+xn+QVKiulTBS7PvXLcS6nVYjGZ2bDkF9KiVAEm4
	  +yZkVR4tLvDDongL82rqRn6AF6zq9YjERNJv0MPid1ynX0DD3HjmFme4raDNR1LKBZk/EeOKla
	  m2jKmoqrbz4dD7TG/0IQa1rmOjUCh83mfUtBkTJwPa1CcSDEDO2i3IfCxn6PcMzRRjM/ITC6JP
	  LVL3OCHItq6Q6Gg22MgUkQAGH9NnVnlmyXg+uw0NYNfpUXYZPQvUM4LlOoWH5g1dFrihQaYz7Y
	  G0/+pVYOKTrC3GbsTxhLnmNgG/O2iu6caO9pYGN4K6STpg==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=N58h0fL73J3dRw3RKmttzKVkltw3FKkQewG6N/YWhd0=; b=10TEFtQgVvt38r/3rCyk6MmxuH
	P5aoQ6RRdzBgK5McUt2lr8GQTJ4aSu6v1C5cWeEvFyEuTto99J4tNDEBQydXRFs0P/iRj8sikT4K3
	zpxcUyaenhiYvnYVWnUnnQcBZn+CtAQPCkTtCD3kAI3TELJkth9MU//LXjLQOW5+ZuR8=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82P-0000000Du0y-05bz
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 21:20:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=N58h0fL73J3dRw3RKmttzKVkltw3FKkQewG6N/YWhd0=; b=UzU1a5CMBJLXsH6+X/ZK2TAK7e
	ynQ++EU4a9C+HXXZuAIDi9KV5o+TykILuygYGsywhIA17uhj5lVQQeUsurupEY6T4/T0zqg0v5d47
	8CnqJj3gpPgqh+A6SfZmBa4ThaMEbK7xVpku0St/YonvSPpKg7r6fgzH7n+4zElxn8Gg=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82K-00000000AG6-2BV4;
	Fri, 11 Dec 2026 21:20:16 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:20:01 +0100
Subject: [PATCH 6/9] spi: virtio: simplify transfer_one return path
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-6-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1675; i=francesco@valla.it;
 h=from:subject:message-id; bh=b4MMRoXVDSZxQ40OIrZuBg8bqe2qX6eRMGcdMV6FbDo=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymbznzt/SYOM5uknO67Xm++2rvzmttt5+4JiH08+l7
 hvPa4erd5SyMIhxMciKKbKErLtxb89c829pGxgfwcxhZQIZwsDFKQATOejC8E8jcSPHLpE8jqWn
 vO5cZVzUEfXi6WVP91uBe+Xmcb1J9F3EyLDj9PHUi8+zuhvSk5Iag6NqOqatiL/lvVy2OSpgCt8
 Pb04A
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 71c86079cab8b60d7e6dd4660b5a5ae8
X-AntiAbuse: ID - 71c86079cab8b60d7e6dd4660b5a5ae8
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82P-0000000Du0y-05bz-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The SPI framework already sets ctrl->cur_msg->status to the return error
code when the transfer of a single message fails as part of
spi_transfer_one_message(); remove the same assignment in the driver and
drop the corresponding goto label.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 18c01f51cf43..de27f62c9027 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -209,7 +209,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 
 	ret = virtio_spi_set_delays(th, spi, xfer);
 	if (ret)
-		goto msg_done;
+		return ret;
 
 	/* Prepare sending of virtio message */
 	init_completion(&spi_req->completion);
@@ -238,7 +238,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	ret = virtqueue_add_sgs(priv->vq, sgs, outcnt, incnt, spi_req,
 				GFP_KERNEL);
 	if (ret)
-		goto msg_done;
+		return ret;
 
 	/* Simple implementation: There can be only one transfer in flight */
 	virtqueue_kick(priv->vq);
@@ -250,21 +250,13 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	case VIRTIO_SPI_TRANS_OK:
 		break;
 	case VIRTIO_SPI_PARAM_ERR:
-		ret = -EINVAL;
-		break;
+		return -EINVAL;
 	case VIRTIO_SPI_TRANS_ERR:
-		ret = -EIO;
-		break;
 	default:
-		ret = -EIO;
-		break;
+		return -EIO;
 	}
 
-msg_done:
-	if (ret)
-		ctrl->cur_msg->status = ret;
-
-	return ret;
+	return 0;
 }
 
 static void virtio_spi_read_config(struct virtio_device *vdev)

-- 
2.56.1

