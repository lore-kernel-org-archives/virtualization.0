Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105125;
	b=zTXvxWChH6J3G4XWBJhC/yn4rgZ+/fq1eiBypndriLNz9yyRtqUTM4YjEZcTgb2Qvrvq
	 GIxzhnxIc8hK/uIGDZjjrkffDMdt2vdsjIsv/OuQEd7VRqEthYcfLV+vTVPsV+RZKeKPh
	 VTDur94AZFOa9izyPDmctThgaNL9VuZai6dHX9fbIrvVvLwHS1w1YmnCQRap5aswSYDFE
	 5c7wFgbzQrLg+wHFRQrfLFm5g6J8hJAZed2+cKRx5o/pIkwP5EncvwM4WKEc9eEnLxH9K
	 zy7eTTb8rcWRzRtw6DUQz80iGHGqfdMBsygjnvBByqaDyfYe8bORId52mcGmOiu3zeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NT3IlCiz0mSFkTIB/iOH9pkFJG2qrpygtW3RIg1haCU=;
	b=gUe66o9SG8Wl5geRooWI/C/SPHmTuMAfDHaMYBs7ZQC3cR29o6DN4J2XzVNVH4cOWhK3
	 WErNvIV+b9UyGXP7yL84BXjrk8nic0eJRSCli2rjqlwp0/g55bGkx9ofu++39qbQkjPZC
	 6hhMXiCPupGCqCEI/oGTufXGpMMvBuPi3AoqbCPGCk/xgYGoiYVABtItBHSnVDZjU1Jaj
	 BX+eAQukMkLTE5rv7GV1bwGBpZcdvU7OnOhqGXs42cbSEWnG9a/g4fX5fUUG42od3qJP4
	 Bm4T8Uxkfmtruwtqt4ry7jJvg8XlL5VsSquvt0IEBUh251V/HdvKndVY81iID+A0NoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQcCfSIR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25C7606A31F
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 09:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQcCfSIR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB951F000D9;
	Thu, 24 Dec 2026 09:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105125;
	bh=NT3IlCiz0mSFkTIB/iOH9pkFJG2qrpygtW3RIg1haCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SQcCfSIR3z2K0ol+irFc4B5bXWmCuD84lI1saFS1FEq1CwJoJQOYupsRXrM8yP+5B
	 mobWNbpnXR1NvDlQTHU0Xxl9FnHmjCmGKARKgv1A/Fpa/Rca6cOb0ZKdMc0jTQXNnC
	 Rw+Xy2UpnwOqAzDrEE/riZ66hOwGnVJI8+Bf3VA6RqovhHLbMvDgEUjw2xS6wU0FOC
	 B7J9Vt9+YvEXMTOng8qwYvvvPpkKwhiqjl+R65kefNikq4QPyapJXpXc0ZknnNKTUP
	 WWOSRFSUR4gfwPuQP05CIhAtbsN9IitVyy8RxUf4JwzaaBzRZCsRXkDmLlxLHl8TH/
	 W3HqbtmkTueRg==
Message-ID: <sashiko-outbox-287143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v5 0/3] virtio_net: restore the receive filters and
 XDP on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261223093744.5708-1-yanhaishuang@cmss.chinamobile.com>
References: <20261223093744.5708-1-yanhaishuang@cmss.chinamobile.com>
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
Date: Thu, 24 Dec 2026 09:38:44 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("virtio_net: restore the VLAN filter table on resume"): 3
  potential issues (1 Medium, 2 Low)
- Patch 3 ("virtio_net: keep the XDP program across suspend"): 3
  potential issues (1 High, 1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223093744.5708=
-1-yanhaishuang@cmss.chinamobile.com
