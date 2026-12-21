Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858105;
	b=djlv5wlgFTOInmPVXSCxaEehSRtJQUPGAqY8i2Sm28AXPut8cklT51hgU5owNfNRTNqA
	 mo0Keis8zbW5MhgIuywI8GUFZ0vGachMb3/9gasWC7ntacowCe60LpbcsM8GNbs+nIwX9
	 O8cA77a3qtxgbk11j5y4xR4+2B4ixWOczI9kmt00cQ6/SOTh+Pk71QcJkLDJKXOTYhGtN
	 VwUpzx8zXIGeC/4qEUk40JQXXwPXVqYoeoM2XVfShtnwJuPzeag7/l9RyFuACgHqtQUZC
	 dpyGixsKpQhjlehmT42X+Wo20RUNN5zK/rAKQ2HuXSMgIAR+UjpR6/vK5H2fb4NOdgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858105;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nbqco+OdSLUYKurXM7OO3CV/FvRjiV2p2cW29EMMq18=;
	b=kfYlKUPzjFaSioQ38YPmzrhbASeYoo99m21MFlaGs4Kd0TcJ/ZdbOT3q7MMzdxaE3b/s
	 N1dRozoKTLd9iWIFPh6tWXc5n5qCQ/TDvoqvugAXrODIJU5DPXOCBq+6HQ9l9DeBKAfnI
	 krIF2ZF/Zog3fJVAfhYhKY8XxcYAYdq2KbsANiQzWwWUUCpJdUaWuAko1nPjKJAdnWNPT
	 dIhYVbZuEtqu8TImULMdihTUlphzVQcW81zdxBgCBSUIWg4n8GHdMAlJtEMs+7yki6bUj
	 l47N6STgrckTLCvCayqxCNAgtSqE335dHcKz9rFGDMEEodoy3ptYj3BogSvC7IXyAZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BiQr46aF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96187606A337
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 13:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BiQr46aF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AD491F000D9;
	Mon, 21 Dec 2026 13:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858105;
	bh=nbqco+OdSLUYKurXM7OO3CV/FvRjiV2p2cW29EMMq18=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BiQr46aFeiGgcKD+FRCE+Nm9jgjePbRYda7EQU2sbluUbl+eqgA1A/AWOUHFzqNnt
	 DdvkriU/m5TsAphzppEwDX2Mj46+Mrly1NaDyOFrJxF1xPYdyyAOFkeBYtAMUTV+i7
	 FUnTQVE+/o+okL0IWPZZjmzB6aSVQAXWO74yaaWidBwqV7G1cVDrVrXvXhpZRqXISF
	 G2ORVT3nI+evouaQ6GK3jXwlaQsbTQaIiW8wCsCPDoXkHcaZp1mM28uFvkTUdHP4xG
	 pnVKQXHH1oq8MhuR2rkPnGRysbaUif9QaFDbN6RIDHg14F1dCMJN75Z/0S+nCJOilc
	 tlrOLv8mBQD2Q==
Message-ID: <sashiko-outbox-281652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 0/3] virtio_net: restore the receive filters and
 XDP on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com>
References: <20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com>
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
Date: Mon, 21 Dec 2026 13:01:44 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("virtio_net: restore the VLAN filter table on resume"): 2
  potential issues (1 Medium, 1 Low)
- Patch 3 ("virtio_net: keep the XDP program across suspend"): 6
  potential issues (5 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220130103.1250=
6-1-yanhaishuang@cmss.chinamobile.com
