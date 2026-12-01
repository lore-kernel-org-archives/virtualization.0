Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123511;
	b=m53w6Nw5yUfwVanvDxZsy1xAi5NuMLmp6Y1xBbvVAo1mxuxG6L/aIKNqgsuieUAtBACj
	 hbEfqxDfS3zLuAd6O+X4UbCMXdDcjBCAfvzS0xguowfvnD9GIXpdEY4yr3j1TJt9Dl/dr
	 eKmcl/JYStunIr8CG+0p5UJAb2tCl7cJoZOsEjMDdsgrU+X/r+JK6GkCjQ2ap1c90I7M2
	 FIiuYTt3GUpOmN44Tif5lj5mIiA4WlMhZhxnosJZziJxMxb790kIEHjOK02jxlgAL2RVb
	 XCB6xDX0BQ1cM/6q9xHapipdcJxYfNJMioeUy+je7CJa6LCAVK+HDDdVU7zHxjVVt+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123511;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SsKvSMEFgI4rQLTpOitTVK7ccDZhQnOjw2QLMmVJbFE=;
	b=JtuWAYSKzc+16TCdh0t/LKCjoeesOJ/hiHwELu0hAH0wDaX+OLtWiRYcluaJJKOj1K4l
	 lcrx3gdZcliZ/Jx5SbgtDjJEYqKr1chcV2a2fff0tM+OEpcPZv44tbFZD44vQYBVxIXno
	 laR5ap27UjfjDPZPuRq9udGIZq3rFSq/A8u9rT/RZ1a5NJGbr0eSRt7n6a2lJta7rD2cS
	 CUmrM08ZI+DhYd014z+1V6E6D5WYtCYTzNw4kXx1FdVioRpT+HNuolIEcQZpcDE02r/iO
	 UHbFCPQL73TjjUlFdSc7VTzFo7IVMy8vq0A9HoTVl4scMzxtm3uQSXwWVK0HeNad0NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PenMjeaI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBF2606A31A
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 11:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PenMjeaI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8F41F00897;
	Tue,  1 Dec 2026 11:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123510;
	bh=SsKvSMEFgI4rQLTpOitTVK7ccDZhQnOjw2QLMmVJbFE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PenMjeaIa1obF9cecZpgNAxM9AwbgEGgBdiMqiKaZSmTITA2BcecrVG8k7lkmqvc0
	 wTBB2cidfYDJ1jO5+UJ8gCymg8TxHhSnf6rE0J3PB5jMLvmjA/UYVugS208kABBg+M
	 mU2DTaHuOG+ag9iUE4lpAg/GTA0p1Scxrq5oG/aL9f5Y5c+42RD5WKgjSu7KHkst7J
	 BZvad70TLgdR6kCnpg6sc5qSpAkZxlo5UxNcumNcUpoQIg+IB63LKr2NqPj+NLxlXp
	 2IHhlNHSGrmEBsqAwumjWymVyULMs3FTLLEdbEAafOA0NQKjIR3RF+dLcHjIjNExB0
	 PbN/C4ujc/Tvg==
Message-ID: <sashiko-outbox-243133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/5] virtiofs: fix DAX range leak on unmount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miklos Szeredi" <mszeredi@redhat.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261201105855.430993-1-mszeredi@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 11:11:50 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 2, 4, and 5: no issues found.
- Patch 3 ("virtiofs: retry request submission from the worker o..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201105855.4309=
93-1-mszeredi@redhat.com
