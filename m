Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424959;
	b=jbKhcO7mMed3ClNv9gz0nICw1M5b0RgLwLHihRsbtcZ//v9G+hNcSk9QY7b5WZ8h2hHE
	 6EhapanWlVXkhwvowr+SDx5btRgJVQtw88fhFo445YmFZbUE5zZWfV5uvOtaZ3xpghFWZ
	 hXlGpcfwswNRZWIJo0XtBZRRnKCxUyuEXGPM9RDPfKIEv9qw7pkfpWi2jUejVoJqpQwQD
	 60/JAn+7WzKcs/31vKCvwUsrgS3Z/ik9PlpgAkhfHDF1M/Ke3DBHRys+VeyfLsICFsjBL
	 eiggVPuWQS2ehRfnaSN7nJuv3pq+JEjyRhymfULpftt6WlHbQJN13xUgpWkMqR/PYFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424959;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+J5Z+XELaj/W+IFU3HAM+AKKje/w/GxyZhWYCmrqdWE=;
	b=1PHf3Myl+qbCSst0Yx/n1zMpBhDJmdaq9BDgr5kYLbkYFuvpa4XafkDIe4PMo6T39xNZ
	 z9lvQQoIQYhFApK2OBkH2k33scmJQ4Dt8xXmpGdksr3MaGhhuFiRUpbx8Ip/bOOH23+ir
	 GKl+UdCTMKe/M5A0OVY6rZprAROghmRqcxOj5CFq41hXdCOUVD5I+WcZrFBQ5qwGDznZu
	 ogjeCFioC4WKfcKR2DwgVvBNeu70eVaUu2PJOsEyqa9PRpW5pA3XnoGVW7Yq0mICBNXab
	 T//ZRxBNWHNAsthOLAe1tNKvQGcbWN9Ud994TlBH8/smpJe2qhdump2YDOZV6ZocbjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2XvYJFM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF010606A68F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 02:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2XvYJFM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595811F000D9;
	Mon, 28 Dec 2026 02:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798424959;
	bh=+J5Z+XELaj/W+IFU3HAM+AKKje/w/GxyZhWYCmrqdWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I2XvYJFM7P/0+50zn4GMe9FN8GunalBn3IY0TAb/GkSG33x4WR5GukaPd0qy3lVuh
	 2OkSLPAzxaVrInxS0Atup+rh6Q/FI5vMsJjeyWNl0Rz0cIXLiJjIZNAoZul66sn4J/
	 q43j0yxOXUL5nicnDDSxLxwFUT5PMCYEEFAg9kTdip1dNVxTRjtEKLe8bGFXktLgpJ
	 NxZ5GMhbl+5BO/24Szgc6dfBqY7IEVOuMubjnEYfJH2zx7NfBDBnmCQFhbHe/MT6CN
	 mbrPlxYIVcsXSkBk65YsEfvu+NRs2liEPac4U+vzlrZNfAjpCHJ3Fiiahdca8LEWgt
	 w4Kr9FhrZEiSA==
Message-ID: <sashiko-outbox-289932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v6 0/3] virtio_net: restore the receive filters and
 XDP on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com>
References: <20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com>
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
Date: Mon, 28 Dec 2026 02:29:18 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("virtio_net: restore the VLAN filter table on resume"): 1
  potential issue (1 Low)
- Patch 3 ("virtio_net: keep the XDP program across suspend"): 7
  potential issues (1 High, 4 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227022852.1228=
6-1-yanhaishuang@cmss.chinamobile.com
