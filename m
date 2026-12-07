Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649916;
	b=OwcC9L/uKRE/kd8B83TpTrcV2L1L+1BewslSuhf4KC7EXny4M/XTCZ+PcyHtch5QqiO2
	 NdemkwKW10kRoO5ovTOJDHG8cYENHP+F6353OxVLISwJA94Xr0LN9GnzAIQjkSv1jQMDd
	 wH3l58VF5dw3nTp0eZYGaWORksKjq8huQUmTmxFzgsLD64J7AxkmAGXoUi2tb/1UaPJWT
	 bv8ODQPuNWg4Rf/uVBXXTJimnevBdz+RbQPm0mdsQWX3UnzZBLtFJKJ2xx7/lLZk4ZSKF
	 th6oWQQ75XRRZZI12yp/VXZQkYXeCTCp1BnTlvOsbarkDAvrfaMxE4nxodwkK6b/5xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649916;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ANw8dIyg85UdfqqMKo8U4YYW+LcI7yLASQhKJ+oCNJo=;
	b=D2t36uKIF7ypE2/n2YAapXPLb7wFNgW5ZwYxN5nYyz+684TiprtxVcb/ViyrcY6kfBYj
	 avC4dQkpGTVJy+3C7X34AZcRSkkVlJ0FUIdkv02CAO+Xb/OGpNJIwnBrqTWCVeVpoFRRL
	 x0prMPakOoKkOIOO+bmZOUhsuiTxjn15VZMpXD8Y/sEcRB5ZmR7zpzxq1kJQsbeUwBC5Z
	 2krHGUZ7cYuWnk97McUWSlDzXF7blmQfYR10Waa8fRcNKvH377ZRrWuZKN2ZObnpyG4GH
	 3We+QzI54YAxs1sdTQIgAi61P7Ds37VPDoLDNZr0toB7NYHlWwtgbQWz6rQRozGwPEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcSbPQ14;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9948B606A31D
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 13:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcSbPQ14
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 253281F00A14;
	Mon,  7 Dec 2026 13:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649916;
	bh=ANw8dIyg85UdfqqMKo8U4YYW+LcI7yLASQhKJ+oCNJo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VcSbPQ14qfYiIM/I7iBxKgVE1u9NBUDraBbDZX7oa8PQghxb0uAWX6P1yMMRU7JId
	 MwVFJQLEBaPLfBFFwxJ7VtVBi+2qWx1TJbdaufBl1/Pr7OEhnUTLK30flIGSAQZcn0
	 pVPsag1bPvzSnEXCJ5MCjJDGTvANXnK/CRIfAtZYpo6UrYupkAGwWjFrvLy5WJPZrD
	 5p3q3GnPG/su5j0JHXTpjgDhXWhzQeg8aPIK5o9HoPFkg7ZeQ2yrYb4qLFX7rMi9ih
	 VPns71X6ifeapDpN5Mz7Yu1JEgb3OXcDRXtA1nvUTlyK+1eRMT3KU1+1cKZTsMagRc
	 yep20muUg7LSw==
Message-ID: <sashiko-outbox-254127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] drm/virtio: fix teardown workqueue UAF and
 unplug BO leak
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207123519.523-1-luob87709@gmail.com>
References: <20261207123519.523-1-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:25:15 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207123519.523-=
1-luob87709@gmail.com
