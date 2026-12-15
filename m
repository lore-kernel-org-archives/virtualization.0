Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323190;
	b=G0CvmsCieVmfrx+MFxGRTttn/tMJLv04nZpX3m5g0RktrCmKI2680b4fk2DE3EmdyeDh
	 5EQSpopzE0khVMKRFhKEJn8RIcclK4LLy6OYU9fvq3sxM/CBSo2KdgWBEw6Mq8Dkf210B
	 QbOVlNRxlgCng4IBql7uHsN5IwNxlvhBn+aVUhbGLZTC9n7NvgolHOzwJqgrJ8i55ToIu
	 VeXHIhOyhQiOfV+w1WeE/e9y54udB0usdXllT89K5Fgr7rvQ/F+dn+07r8lnE5mVNa0N3
	 W2LCF4uzyCnYSt/S+4ckjKyN70VqVJTAMSrmg8ni+EKaYPKWL22sIikkrJj22/bFVXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323190;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3E7f9vRpaBdo9LvCoHRphw+IWOa3tfIGd5HWioIuyE8=;
	b=Vdyi74rJXX87IeGW54T7E8VKjAoMQq0tCsXplOTLKDuxR2BXreCgw19mSQ2nMLfBEMF/
	 8jubFDMB5fSv413hWmJ2k6FCDJo2hdY2So7yHEFMYTizXu3QoPMm+5BPOOttUEJJrMZEZ
	 ysQ5GtNqzEWkSFYkKg7PmKQxqSigxLsgPHz4DttftUmIxG64LTcjD3sj/NUk8WXccVPoP
	 vfv8pIdYkfTbh1k/BJJraH+NMKcnGykjN47L/qL9PEMc30l11HWMpTJDej3Q4AfCWntzv
	 WB29jvXcsCwXKCdtIlshYOtICVkp4zgxnVAUOKJrqL//Ltptt4JGmRQT0etWfvXTfZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f6bRr/6j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1252606A322
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 08:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6bRr/6j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A7901F00936;
	Tue, 15 Dec 2026 08:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323190;
	bh=3E7f9vRpaBdo9LvCoHRphw+IWOa3tfIGd5HWioIuyE8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f6bRr/6j1LkX3cGU++MlNQyP6nKkci8nhI5UWXerMZte6epIEwopJ4DNXEt7oYSqu
	 IxWpxDVLVe067AnFo7oAPIuxDvvFbuRmvLVvpKj2IjstrF14vQR/678JYpfKx3RYbF
	 mxv1yLihlRT4dD1wr3/Vb0f5ypbbT/paierGj+NqLEw+joDOlMEn0PblnEGHFwfrNG
	 41DU41/D8US/I1K3bVId4zyW/x1H3UbuVxpA9FitSrMkk4z6s/YI4RzrvpHHM0dGCB
	 ayMNB7/kPEp7v2ujUKL1CXRm8CwgOJweEHfVb7TOScCXDrpSYDgYDPMyTrAjGfPz9C
	 rLoVo78zDxGxQ==
Message-ID: <sashiko-outbox-270203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 0/3] virtio_net: restore the receive filters and
 XDP on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com>
References: <20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 08:26:29 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("virtio_net: restore the VLAN filter table on resume"): 3
  potential issues (3 Medium)
- Patch 3 ("virtio_net: keep the XDP program across suspend"): 6
  potential issues (5 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082314.1511=
5-1-yanhaishuang@cmss.chinamobile.com
