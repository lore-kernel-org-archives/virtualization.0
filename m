Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402735;
	b=N0/Ym+Uywgv4ek7A/q4Oh3EiZW89/qAsG20OYyopYlVnpTEgvWSzYAt7TLQqNZwgI39k
	 OdZ1Qt3gvPkWMD+CjeBO1A8PDLehObCtw6bAo/idupee5NePvj+M2kjZ07wdyupxhC+vO
	 T2MkSVdWC/0B6cxC72ZeNwHg95GwuxUTqPNvuviiUgmdIjNU2ZJDbQvSESBt0wNXw/GvB
	 j3ZjtysFHEaYrIrVBgCoyaJaIrj2W/CmSHj9Ir10B34f8J9W3lGzZToplNELq4ddCrn5H
	 m8yP/5OD0oNwA3nQl6ZhW79/D18gjp9GqBgCztiyLxjpszgL9lbxtSxr40+ThMJkQlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mT1CX/diIY96r0dzJi73rpuAnXmJKVcgLTyUkxPjD90=;
	b=LcaSPzzSpHDfyunWHRq5WQpLN0TWiCVdHTcrZoEDwClm6Cob4n/ihAXKNI+KAi4dGZeq
	 E+atgr8XrxNvgoILzBtjz8v3jc9sVJihzM1j1Y64lvEEqM3ZQ/mM18aA9s7caTG6YXC6s
	 N2GVGfPhPgUfWWcXX6Wk/jolth+AdHSc6jwj3SaHUBaAdbDQ2c4tkyedlN+XoBveLSLSi
	 IE97XDOd9ewgfdc2rw+DRRKxGXSsL3ir6COwukX/7eZiygX+H4cq/jxsS6q0NFFooW+S4
	 C7nPmqwiq5vRyUwnlw8oK+kR0u32DGUTEesgTMTzaxrIB5OarGaMr2PWsfpPugXyJrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVhts7aa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA84606A31A
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 20:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVhts7aa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55A71F000D9;
	Sun, 27 Dec 2026 20:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798402734;
	bh=mT1CX/diIY96r0dzJi73rpuAnXmJKVcgLTyUkxPjD90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eVhts7aaUU/PVSGFU/pRUZ/dt/DHse3QJxK+qOKmde+Yg5YYE2jQ+0iFUEofXTLZB
	 nTMppOlRIWf6rcAVZT85zvTxK2F1NaB3d59PdME6EaZWnIxUH2jSQyP4CnuubDD2f0
	 vnMyKhQlnZKqa3aaJM/6r/Pbrn1N+TuBnxrfX+Jvc5WOpk7A9CiAdKaafEbZz+YXMW
	 1/kFpB/DerzDC3rUC/uEqm5/sWTofXYCrGwyk7G2lkoPsTln6d8ubHoQzf83hxYSBH
	 8hoYrK82Kt7lyubTYxsk6/4DOB7VOhOJBAqEmrIaghoaTB63ltHD4+HRtNH4VlGgVj
	 56xFFVLOon+UA==
Message-ID: <sashiko-outbox-289783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] vringh: bound indirect descriptors walked per
 request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261227201001.8912-1-bugs@stellman-greene.com>
References: <20261227201001.8912-1-bugs@stellman-greene.com>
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
Date: Sun, 27 Dec 2026 20:18:54 +0000

> From: Andrew Stellman <astellman@stellman-greene.com>
>=20
> __vringh_iov() walks an indirect table and adds each buffer to an iovec
> array, which doubles in size whenever it fills up. The walk stops with
> -ELOOP after as many descriptors as the table claims to have, and the
> guest sets that number.
>=20
> A guest can queue one request with an indirect table that claims to be
> huge, and set NEXT with next =3D 0 on the table's first descriptor so it
> points back to itself. __vringh_iov() then adds that buffer again and
> again. Each iovec is 16 bytes, so an array of 262144 is 4MB, which is
> KMALLOC_MAX_SIZE with 4K pages. The next doubling asks for 8MB, so the
> allocation fails with a warning. With panic_on_warn=3D1, the host panics.
>=20
> I used a table that claims 300000 descriptors, but any number over 262144
> [ ... ]
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> Claude Opus 5.6; I reviewed both of them.
>=20
> Fixes: dbd29e075228 ("vringh: Fix loop descriptors check in the indirect =
cases")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227201001.8912=
-1-bugs@stellman-greene.com?part=3D1
