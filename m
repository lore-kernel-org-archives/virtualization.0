Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050481;
	b=hZFpkwFWqllAMKMgTzLPYsBgQcK1z/K+mONGZJFO9ecmT5JZATh3xG2Ac88+7fCLcxU/
	 9M7G6ypuz4n4nD3qBdkyJjXHp+pJL96ZkBaka0BcoyfCXXAD8uFUOzOY5dL/lzB5ikNbL
	 r7CaYmAUBn48ziDtoJD7ABzQLeUhYrfcXgKg/F5iuIvdd4Bk/DS7teoSEs2XPV8qir3HP
	 1tB2jN18hsGHnyTn5PCkcskZZDNYlln7fF7nrVY08eD0ZeZh5INHjm6kcRBfOr+xRRWUd
	 bfvbJV0MVpsqhYxAnQuBoV1gV8BDtm3QeVviIfJqMXVnQvS4g0bTDirKq2bpm53KaZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6LQQjPqyLfhyXHZIRtW1grSrqtlgrUg9rAB2vjZGTEA=;
	b=C06agkkaz4qb9RjMlEt4JsbJwrzjJAJBPrlOF0C985zP0KOdQzzhJ1ql7wHPS9nL6tQA
	 tk+jDAvsmi5VQjHNE66dSo6zulG7vnEHYzcML8H5e+6l/KctIMz/RibqgkhFjjZuFeR4B
	 LmSj9KfjkpK2tv1DCRvEGWRKxJ3ydHIgFiAaltN1iaWl7D8gvM8BW4SYCCVDUqLeqi7nN
	 IMf/V90qndBXsozaczchEoTIVLsm9F5SYMldC4nT26JkdB7CIIE5SIh6qPqHpuTxCRSNR
	 pyHc+cJp29gxPzLlBg3Id1hAfBbdIKxAkouKzv+BXpGiohBqcpPRu4xowRSXSK87q4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ0e+co5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190F7606A31C
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 14:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ0e+co5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AB821F00896;
	Mon, 30 Nov 2026 14:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050480;
	bh=6LQQjPqyLfhyXHZIRtW1grSrqtlgrUg9rAB2vjZGTEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oQ0e+co5eyszoKZBMzzAjPmSoK3/nvcj33d0qlWhB219QzS/3lGKDLLNSUjN5K1ko
	 XupHrSdus8nmcDWs1icprlWHk7ICkly+tRj80v/O7LZTuFIZvfBobF+VFZqrnYKQPf
	 /r1pRR13braVzMeSYy9xTny/mQ6NeXf3B7Uyd8nm9pCUlkZdD9HIlzvdF5qs5qj4MP
	 9IEar8qr1bV4ug2LVDsDUgTbH922MUywK3pzWS8W/N2hCbHgkf4pjNUvDDUIP5E6qo
	 LlYNDEXxV3KEanLBbznhHhsKFm8rkgWyPhUrSL68v0nwpAmROqZq8jxvWn0EsMaBmC
	 MbRWq4JxE4CSw==
Message-ID: <sashiko-outbox-241442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] virtiofs: fix DAX range leak on unmount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miklos Szeredi" <mszeredi@redhat.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261130143728.326871-1-mszeredi@redhat.com>
References: <20261130143728.326871-1-mszeredi@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 14:54:40 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 1-3: no issues found.
- Patch 4 ("virtiofs: fix forget leak on submount unmount"): 1 potential
  issue (1 Medium)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130143728.3268=
71-1-mszeredi@redhat.com
