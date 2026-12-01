Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117431;
	b=IyNedIUdXU1W0HOWl2U404VVOIRJ6AlyiRgeeoBWu3wX6AGsUhzbR3hjUE5dZdXqhUOy
	 Hv77skmHw514sj6fyPshK4kkuadBCwpP+zj1jeqWAYiF328LYb9mqlxqMAhy104DYx5SR
	 wtUcwX65rd8KUZs0LqOJf2X3oXnOTD3PajQa9iYul0FlWXey99C8/4DdVqtA/wUJaBTrF
	 tMfqI3rwlV7Ep83cWgKThfkMdOJBpjZHCOOoeXEKkFx6wZhLh6cudK1rYIUfj9ZCaXqcv
	 yWCxkVfY1ifY724DQ5Sst6D8maPjOZiSVQesFa1B0gY3L6v+Qo/FsJbKOmAZ+8rCS6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XtCxydbOvmRahaJoFuZl1LVHJBs34lQZ4YZL4KrcLxw=;
	b=eHYzS8eHHsfqRzaN5atVMD+4ZYgG9wvTdlkSdzGeuTlZ4Bclmmxq5qu4/Swl6slxQOkR
	 YAjfbWhEbloNx+4kd/TIudNq6cYn9b9opjWR5vFRJLRC+8GcnDZZMq7mvAw6FfEgWzbSH
	 aSB9ocAc0OsXM0oL6FIQYQaSnQV8XiCyuAEPBXOZWOPnUbuXwd3N4j6/e0Mti0DiEwOen
	 TvQZmgcAVqc0M7GzKpeIZTPeO6FxMXTajN56q/RKxjw4Yp5uxW6WeroEqa1HDHzhlLU7j
	 V3mnZUjq5DbaNGo+hYePf2O1dDyNnaYMmwb6I6+E3R6I3cwZkFMZl9R597m0FRAk1pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SzzNE/ka";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D26606A325
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 09:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzzNE/ka
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E3D1F00893;
	Tue,  1 Dec 2026 09:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796117431;
	bh=XtCxydbOvmRahaJoFuZl1LVHJBs34lQZ4YZL4KrcLxw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SzzNE/kaL1oSlm4uUoA2KrHNUouXHReWBcYYiu/RebLe0GnvPuw8WiZS/Zp1+Jr9q
	 THvZRHeA41zEko6mcmhr2XeG9UbGoeufYmia0amMmROABk3e9pGz4JGdtjNxVmfuFt
	 0Ur81Yr8kJ/WAK0ck+xeqI1fjE4BLBtMCT6NlND6J7K9MSp4G+udxVghbmO3RK7f+W
	 QP9YjMpPJFqbYP/V8N0HKk6BJE9GQht6UMEfz53KUTs1N5yVJFHUp87JBazKw80c8h
	 uRSbZ7elcQOOGP7WAs+1q71Fa2C7dZgNeGjtteJQ54sUjCYMFp7zjOE5p9HfAs5pRe
	 fAXF9Bb2r/nuA==
Message-ID: <sashiko-outbox-242984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] vhost-vdpa: reject mappings over unmapped VA
 gaps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fang Xieyan" <fangxy@xiaopeng.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261201091722.46805-1-fangxy@xiaopeng.com>
References: <20261201091722.46805-1-fangxy@xiaopeng.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 09:30:30 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201091722.4680=
5-1-fangxy@xiaopeng.com
