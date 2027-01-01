Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833303;
	b=H4LIyomXh1CZ5wO8SReKJI8XsMTrxZu2vCOo2Xs005tZw3F+0mIwhHidYyqVXgBpKTF6
	 P37Fazpk4GP/ro4EsIfCUB4f+8rROXk/Uyi4bSoYeO8DizW2h4INKLP0vLotAF9u6uAIw
	 LRNRY07Aj1G87xKuG/Cp/Z0ZdVdUSXtdSZxRioMtkrib+G0jZgTmrPhJAJPs/F48cGi+g
	 al4wNTE/FUHA4qeo6VR9ROQDMOcTKDjW6/L1ILvPL82ADbeWOkb1QabQrJOloqjIDA0X0
	 4/WieQpphymcOX05fDSCvQ32rRfRXUbdCP1gLalgBast1LeHClrwe1VIOJ/wGtOfiqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pPGYhtXeUOseoRKMHzsMMlc13H0BkbI+Asw1ZypUDu4=;
	b=2V5ni+1tpgtj1gEBhvJrUtLvh3OuARUMbQdEIDJCocrCiFFIoCL81j8dsixMdbeTk2w4
	 EXqC15PPuGGQ9R/zk/VYGuavQlpfVoF2hK64gAZM952gay13pxU9lqMHY+4Ku8Ii3beM7
	 +c3NBwK5TVIr+63GBHpfcqHERLVSk1Yjwq3sCEVgJKuNhilQjbOR5Zav3S2cbVV2WqebE
	 8bW89yL0cQO3xLy3D4uS4QVAWz8C5bhNtkeut1lKNp8rucE+VfssLdzWTLWU08Ujstx93
	 VMyUImuoGI/sF5PfII7FXFyWLju7O3gT2L8HlbhtfZm31XuefaWDTVwx9lyZLOxUhOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjII7CL1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4679E606A691
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 19:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjII7CL1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C460D1F000C4;
	Fri,  1 Jan 2027 19:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798833303;
	bh=pPGYhtXeUOseoRKMHzsMMlc13H0BkbI+Asw1ZypUDu4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EjII7CL1PiyunmBCWXsImJuPQn0WUqPS+8c6KHIuekCPYKNgMz/hcIMEsGTenehJA
	 kk4Ogjj0gkIRwz1J/e3waFUr8G9aqglBjOYxHQXqoAegJAJhpV6HKwz9Bk/pZxuVbb
	 xNmZ66tT5AFl4VIWYTTuyZsSYYCU7LECIL8YUa1XycPL1Scj10F6mQozVldOcs5PAd
	 jg/24jadse/nMlNZhu5rwc2HJbec7bPPpfuds7Xo5piVTyy6vlHypF68wdGddB7gSC
	 Lnlaqhi9dI2ycZ21gcqLv9MueoCK2Zq8HgFdhJQGuhRVYiYTC10+Ezxob19n/D+eoW
	 zRWRMTDn4s3Uw==
Message-ID: <sashiko-outbox-294989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 0/3] virtio_net: fix XDP send queue selection
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261231195354.463712-1-omermetekaya0@gmail.com>
References: <20261231195354.463712-1-omermetekaya0@gmail.com>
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
Date: Fri, 01 Jan 2027 19:55:02 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("virtio_net: set the number of queues without VIRTIO_..."): 2
  potential issues (2 Medium)
- Patch 2 ("virtio_net: release the XDP queues on suspend"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231195354.4637=
12-1-omermetekaya0@gmail.com
