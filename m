Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502819;
	b=2eoyfYCYOUhdQ9GDLdT6jl0yQSm/jP3CpfIGLzb3Me6jhcEdJMFQcvol0Tw8vtEO57+Q
	 wVmN2DShF4O0s+3CuWDlLwCclHeeFgdoNTk/mgOIARg3DXjHEzd4EvdeXwgcqktCiUicZ
	 CfRpHacUWsXTuijMyoxYRedCCNS5tYizRk5kXkE/6b8KbWZBB2SHiPMsJz8oMN0CT01hi
	 gFXIyt29N7JSoQKWHYEF9LZP/saxzUzDARzeTWtIooKBllmUCkPHcPvpxtfeTzqUnfW/K
	 4aJXeeqbubjNtEKNxiJasAoODW9eLrHKHRoOiDRiGeL7/afecdMhKN/eLQcqHAh942w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502819;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q1C59g3bo9jM7GB8zH2hRJW/k95f2+2yab+om6CpehY=;
	b=1RFp+AuFV2TaT7SgmiJuNI3BMVwNAPpvlw+RXhosr5NS/RgeQAVzNNz8wWIjaePdiTqV
	 996SJHubdVnktU1xO1thSgLpgAoRaCLGKXtD8gtDGuiLSBgLJCPNktLBlV6lBanADkjSJ
	 XfITIXVX6d1U0OvLYXNG1jHY3CH8/WfUNqbvogRi+Lc/Cbo8+pfIIr0kvaF0ypmvtdqhJ
	 LcLzgIoGB7/8fEtYKekyJfHwfgQaQIsf+0nPGoFgE6G9jZKw2mZ0p86Fa7s1KG5lfrgj9
	 tJGSXO9RRbqdt12yp/mKL0wYyqH6zTl8lV6CNfSF6QBwqwTUtTGwbYZqpy7fYjmNkbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9vdZ5LE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6238606A69D;
	Thu, 17 Dec 2026 10:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9vdZ5LE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 865F31F00936;
	Thu, 17 Dec 2026 10:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502819;
	bh=q1C59g3bo9jM7GB8zH2hRJW/k95f2+2yab+om6CpehY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a9vdZ5LEXkjeYTTsA9uHV/sAA8+9EoQDpd+lST59vQNbWz2vyzs+l324hkKFEQ4YT
	 IE72OHNOJ+RkHtyPvFAtoFLmTRr+3cEgyV2+aUxnyDFDAn9VV+kLxtULRyyCjaw5H2
	 bocxpYwYqn9uWZ1TW6cwN5OVo0Lkx05GlW+CAKT8SzHC8Ga9KoEuDXsO/kZdiEUySb
	 yRWhD2Ik+7dJb7kk15/tYBbyvf4c+g0dJMf1GBp9vZvwSUM4eJg/GgZS4zv07is2yZ
	 sHr2ElfakHr4rleukm13EeQUDUrv7wcNGf8FCcm8IBH6Xx4Y2HG9D8gN5gxMC4ZwGN
	 +j5cjzie3Y9Mg==
Message-ID: <sashiko-outbox-275011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 39/40] nitro_enclaves: Add NE_UPDATE_DEVICE_CONFIG
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <3af757f1a9cbf82eabd265201456f1205b771314.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <3af757f1a9cbf82eabd265201456f1205b771314.1797067768.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:20:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nitro_enclaves: commit message misstates NE_UPDATE_DEVICE_CONFIG
  as full update
--

commit efe319ea8b3ad51c87f398f26bc36dc5597a8823
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_UPDATE_DEVICE_CONFIG

This commit adds the NE_UPDATE_DEVICE_CONFIG enclave ioctl and the
SLOT_UPDATE_DEVICE_CONFIG PCI device command, and reports
max_config_update_size via NE_GET_CAPS.

> A virtio device reports state that changes while the guest runs, such as
> a network link going down, through its configuration space. Nitro
> Sandboxes let the device backend in the parent write that space while
> the sandbox runs through an explicit full-config-update call, which also
> raises the virtio configuration-change notification inside the sandbox.

[Severity: Low]
Is "full-config-update call" accurate here?

Both struct ne_update_device_config and struct slot_update_device_config_req
take an explicit config_offset and config_size (up to 64 bytes per call), a=
nd
the UAPI and kernel-doc comments describe NE_UPDATE_DEVICE_CONFIG and
SLOT_UPDATE_DEVICE_CONFIG as writing part of the configuration space at that
offset rather than requiring a full configuration update.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D39
