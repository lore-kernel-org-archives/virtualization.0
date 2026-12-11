Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032071;
	b=18J2nv3yRamZzDfbmw4wwGjJ/X7ab59A07yaxxUwqUJDbhwLaZwHHWoCL41C9TR0LMUF
	 hKFk4B6TpS+++cWKMQCcHJ3M0dWPIgBsJGYAqUiMdyQq/vH+CIHbeC2crPJVlgvcIqjoZ
	 Ss44AY7DjHTpjPctCIm4CK4TDc73bFWxOE0TnEpK+T/Ks5+Qyxn4UW2S04ME32X5qwxds
	 vINUk8B884N0aKL5dL+Ku3VD3vXlYoERgdyneQZRp287oDCel0V2dumJwXvBccfTj/eXm
	 lAQnFCJMFsHQ9fSLT6TRLbKcwkSPDDGK9Vo+Yjz9hpdKmwPLBCmkC471fVtyWuvbDfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032071;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=XoArW1UnHVXVJso8Vo3uracjyTOlw3hwUNoJnqxfR0w=;
	b=2mC3pclLwQMjy9ZQiTKOv3t6ooBRxW6ezS3e9SsrvGznFghC+cBNe3IBAMCqUGI5n0Go
	 vWHN8Dr/SKocxhzYEacS9wi42W316o04Y29Wq7PF8iJ3tUxSuimncIBpvtAKPrHg3Ea1L
	 FOev68fFeM4GKqygM3OYM9kMI+ZORLDp5B/nMdh1zPE/p4ee1WRd87zpfFFPtTDXw3tzm
	 GF4fpcBnYr1rMLJ87j9hf1FzHbGVeummEofaiKHp7BFe5yhrkRDcXhZFyblPwANLtfh8v
	 biD74BlQ1PU92uV6rV7RJ3cOJ9Zl+3FcGQSAzvfwWae5Jd7S2SSqMUIX3MHXRdPxPGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=KsQqR76W;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=HmjNZdDz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E931B606A335
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 23:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E931B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=KsQqR76W;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=HmjNZdDz
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032070;
	 b=h1CMUPf8O9iPfKhTZ5Yh3P9bjI0fWc42+B7bNIEJnRHeuGvks+ajgOf1RYHfrSAYJUSD5kodIH
	  guaJpfe9H0Es7nunGF87yUKKPP1arZM9sKV3Uwpq5A3RpJjSMXZvYqpLIZ/Qwt0Yfk2r9bR080
	  004coTWaqPKHJJo9wzVBShXtIfnpPzyzNVTAyhW+LTQT58Kb5TiVpBjpy9F1JlBmiKjb5XjvAt
	  sX/cud88jjNCEI3bFSYId45Dtnjia+kNouFIcDU0b2xQ0gfzr6T/CVpjDoarEQRR440rTTMLrV
	  YnJcIAke4BOxmXh2E62+oZEZxi2JcXA/RnYfRS3E5nJnRw==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032070;
	bh=SpR52EXmBJgbwZSDXYdPLSDt9KlGrILmrRI5dW4IAGw=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=VZ09OS3h6r4j4Gu1dj5NC9F+iw7EO1J+GNzwxgXJYUDIk6TtJJO3JxSuj6pYNesAGEZsazdIR8
	  rCfqGaXLGR3EOKbcfjagW71+6RzTu81nLsPKeHX8FPvXlzTEzGOy9Bvv1d55LWeOjsWcSP7g7G
	  gUWvyoiud0HJW0ZnqGRhZejsLke3Rm/QHtDlrm//CaFe5bM8+b2zVF7GGDFG4HUyB53G0/3oqr
	  hLRmwb2+WfhJcPVGqzXvF3LwgydlXD4VWqlKfNftnvJ9NU8JuH1tA8rQoZGBh38Dn5R+wYPOlb
	  xkp6U3chI0rVg+8rmln78/LfIsApITDnjD0Bmm2ETGvkzw==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=XoArW1UnHVXVJso8Vo3uracjyTOlw3hwUNoJnqxfR0w=; b=KsQqR76W8PnbbgT2wThOySrI/z
	blx8GB2ahzaBboUrDmUxe1+KVQPefoj9CJXbQlJ73I1Mi1B2sBnUp+jQ7X7ujwfHOkBXdju10YJWo
	9o4vRw+sLNGTUch9ZoAHuug3+dxA8DsKmEcuY7IW/kE8uUwu75ZRk7CM1t+UdKn3XZwA=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8C-00000008AAj-47s3
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 23:34:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=XoArW1UnHVXVJso8Vo3uracjyTOlw3hwUNoJnqxfR0w=; b=HmjNZdDzKneUXkTf4U7ee/MSQ2
	1Oci6JoGQD0I9O4rqaCU7wgA88Siezls1BRfA9Kp8Wtv85AlOq/l4Dy8RhTmfcVm/c+yp+XNLEEsi
	fr/JQeQOuCeoi6CiaH9RmEHMlRlwmx6yPtC/IQxscISTO3+PIJrZKn0z0xYdxyJbp/CM=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA88-000000001nt-36Jb;
	Fri, 11 Dec 2026 23:34:24 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:04 +0100
Subject: [PATCH v2 6/9] spi: virtio: simplify transfer_one return path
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
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-6-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1675; i=francesco@valla.it;
 h=from:subject:message-id; bh=SpR52EXmBJgbwZSDXYdPLSDt9KlGrILmrRI5dW4IAGw=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHVWrnx9pkP8bNbHARvq4snpd+BRN/evpl7fLRM1cy
 PdfJDq+o5SFQYyLQVZMkSVk3Y17e+aaf0vbwPgIZg4rE8gQBi5OAZgIFx8jwz+RC89vNDxfNGuf
 vZp6h++fu8efJf1azf3XSnvBqux/Xx8zMvR2Xfoo3rnt4/ZvzVJHU49nzoh/lmBqKXDAc43TlaX
 mj5gB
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
X-SGantispam-id: 56fd4b53c26229afe349aba093815bce
X-AntiAbuse: ID - 56fd4b53c26229afe349aba093815bce
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA8C-00000008AAj-47s3-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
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
index 8a2e5192b3ca..a41ba66cdd4a 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -212,7 +212,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 
 	ret = virtio_spi_set_delays(th, spi, xfer);
 	if (ret)
-		goto msg_done;
+		return ret;
 
 	/* Prepare sending of virtio message */
 	init_completion(&spi_req->completion);
@@ -241,7 +241,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	ret = virtqueue_add_sgs(priv->vq, sgs, outcnt, incnt, spi_req,
 				GFP_KERNEL);
 	if (ret)
-		goto msg_done;
+		return ret;
 
 	/* Simple implementation: There can be only one transfer in flight */
 	virtqueue_kick(priv->vq);
@@ -253,21 +253,13 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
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

