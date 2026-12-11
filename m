Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999804;
	b=AN5Dx8GFBqu6eaYDfYmyR0R+niI/IBvCn6g28M6BEmFcT+i7chYxNyLUrNeB60re2nLq
	 ZMEwJbiF9Mz7OFEdZfflBWkfEImXOUdIFsuAueFhrk5UGXF6pQQdYCp1vzSMbwnX2UWDf
	 Oz8gs+6hJ5JBMp/2kO+wQxYmozNGne8n48LKiMUgiNlydviFAbhOtTyJ4weIZRZcDWqQC
	 8yUbHt96Qk7w9jgwKVMyqI0eLMuvOgI6BAjw0UY2SpbJH6lbqwb21oxrl27I+dQJqMtp9
	 KEpnNTZbhS2tTm7G1qeoK9RjsRL6D1IHy8DxHb0x0feunETyV5DxkVNtvrCZR2UXQLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mteQ7Vf0b+emTX9uUT6zhZG6iZddzpbOwtGENNzsNyo=;
	b=UhgfB57WY8MSAlef3r1dvzWtYu5ztcQ14A5YffV6CazZ0f4E+FMt0jO8PFQoiMBPyodz
	 6DclzoJmUJOq9QTX3mE5JXuBF/e/PsINVmI/xvwYjUlHCsX6MKz/xW04fZGSXL+5RcvTI
	 o0gGl81qPeaTjoezxAwuT6+Yzf/0kQhkbnvnNpf+5GNKgZKKFyOgdTYUtwEcGT87SKcCV
	 UoS/4Vwkx2T2jkrs82o8q+tGguD7eslD5+Kwdr44lrpqRBPB4mZjk7XlgjrgIBlXUIIED
	 l88SakV6RLN8NTjI7iBoASJl678y1MmueaRUCbWM/d+J0sdJsu9ZMSFuZbETFfxQJog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oN7RUZj/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E24606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 14:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oN7RUZj/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6C001F01564;
	Fri, 11 Dec 2026 14:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999804;
	bh=mteQ7Vf0b+emTX9uUT6zhZG6iZddzpbOwtGENNzsNyo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oN7RUZj/yHFAIbz2WUI8wb0AcsXB68zOnahxXvMs6QcLkK6nGztEs8EK9xXitmxKL
	 E7mccZDIHV9qDCMcivKQEEuKyFfn+TLIKmJLXzuWF0Y6Hd/KYh5MgWRZNOecBP9YUp
	 6cFJyVr1AqW3aDjhuUlWKbfkP2DDDEDHc1EQKwsox0Fodekb4yzhpzXVn0krbWgI76
	 /VLujzLwPHbEfeZBdiTlYAPOGJLNt6lLbGue/os5m8ymszyrFBzSx3L5GHgBSi2QpV
	 IY4/rtgvl4n9d1NGydOFbZu1879nYs7J4RbaclMuG7IolpVecildGi6QhZ+QZqrma+
	 7qJN3r30yc0bw==
Message-ID: <sashiko-outbox-263705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost: log all IOTLB segments of used-ring writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211142519.94248-1-bugs@stellman-greene.com>
References: <20261211142519.94248-1-bugs@stellman-greene.com>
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
Date: Fri, 11 Dec 2026 14:36:43 +0000

> From: Andrew Stellman <astellman@stellman-greene.com>
>=20
> With a device IOTLB, log_used() stores the segment count from
> translate_desc() in ret and then reuses ret for each log_write_hva()
> result. The first successful call sets ret to 0 and ends the loop, so
> when dirty logging is on and a used-ring write spans more than one
> device-IOTLB mapping, only the first segment is marked in the dirty log.
>=20
> Keep the segment count in a separate variable.
>=20
> The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
> Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.
>=20
> Fixes: cc5e71075947 ("vhost: log dirty page correctly")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211142519.9424=
8-1-bugs@stellman-greene.com?part=3D1
