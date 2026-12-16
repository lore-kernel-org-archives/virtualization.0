Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459070;
	b=rNgZRT2Pg7eGe+njH0MEHTjBr24yYopVUFInTnC9RzTewjz+wztwhPt9vl9h3HmaF+ex
	 eGQswIq1Ws319fR5Sfi2RPdd3F66djhSeB3UNjswfrXrpb5Z1MCe3gCh4bpSlVFRhRNtM
	 p8a/T3RlPIJeEHuqvBJC80HE5DBIgm92qzThjQxtWc33Re6CtjCiMqrAaJ4k6jZKXzqiY
	 TCVndzLw/dd/2GcbVJv1H21Cvk19tF64jllAlAes8CC98kQZaRlZhUyhZXG9L5CEX8Blh
	 qo37SeS+UoLuMWWo6909vcxmjCyaoSD2nRSst7idfHVBWi5sCv0YSDR7spSt25gw+IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rFxdornNFoTZk65ItigLCupD/WTT0NsGs10S5moJwpc=;
	b=lNCGKOLYvVUqj2kplPFcJJc76KpKfbnfJMM/wX9hjHbpsra+mtdqXYkMVDdSh83mPCrV
	 q2PVc11uJopAzSzPBeFAG/hfP7gSKVZPR1N7Wx7Iwa16uoIgPJK0aNThZE5ndMc6gle7u
	 L9RqPtOD7OFipwXK9kZbtGagXHz9RHhlfuCAgrDg4RbJzD8PS6YdN+s+6XnT96KfQTx6o
	 5RffF0qX5ZdmHsNYpQmBxcvd1od6o++j/KA0C3Yh5HCCqXtP3jmmVXIaXk/Qy3OK1EIWD
	 wdaoaNS3LjZeN0t4He9f5C9S+BQ6m0yqZAKlckm6mgdgniAc/CRZc03cFN8vh4BF+eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iN9LVWES;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D73606A31D
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 22:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iN9LVWES
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2CEA1F00936;
	Wed, 16 Dec 2026 22:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797459069;
	bh=rFxdornNFoTZk65ItigLCupD/WTT0NsGs10S5moJwpc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iN9LVWESr6/8Zg+4vRLCSZrUua0ymohOHXp4IdpRFMhipAtxFmvx6/crIgDtVnB89
	 RpVWf02NxJTYP8EtarDyaEnmrH7mHHpVurQcMy+HVz9UclGxC3DV3GVWmuV/3gAKa7
	 QAqGb18DaX4hWRdkRSji/yaZerPSy89O3Rs/10/qui0oWnoH7WtwV0CVe1XieUpAQq
	 OmWGvW20YE/G1Z1vY+JM0SdXiAV/lUkNu9mSGprE5SuIJHDwA+BdJhrkypmgPYpO9J
	 hPzm063Pk5H5aobPI9ovjqikAWltpZFsPK+6tOz0lYBtkuwq7BxemBf3R3ZZeAfaRo
	 8rqFq4Cs0ACmg==
Message-ID: <sashiko-outbox-274095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/3] virtio-blk: Support extended device identifiers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kevin Wolf" <kwolf@redhat.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261216220002.165095-1-kwolf@redhat.com>
References: <20261216220002.165095-1-kwolf@redhat.com>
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
Date: Wed, 16 Dec 2026 22:11:09 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("virtio-blk: Support long serials"): 1 potential issue (1
  Medium)
- Patch 3 ("virtio-blk: Support device_id and scsi_name"): 2 potential
  issues (1 Critical, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216220002.1650=
95-1-kwolf@redhat.com
