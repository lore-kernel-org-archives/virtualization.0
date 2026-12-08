Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765631;
	b=g85tPsywXk/keq7POTyIFboteVTUA1DcKt4YTpYCBLbPc4GWOXjw5M7fffgofOs8MEzQ
	 QR6rO3RcfZfDLufHfKvv5aWHroDl0c32ORogexzhYuE7Rt5MEs3Zh2L2F3x5BDOzPHIT6
	 GIn/6KlWoad/T7r2vqd0HieNPmrBeSLbHYCdVa3af4xd8O8Y8LXbVj4B05VHTWTA6Drr/
	 yK3dbXrA1A/C+B05Q7IYqBAyRZJPXp4YLWzq8VyPszLgic/AlQtvmGbmPEnlOI4BWht8s
	 IUvYIK6mt5YyFKrqvlEs6aVX3Qn53oHT6Vt4BV+FKoFnIMkFu7jh50iENtPkdLcsrZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YBu5pyYUBac2dFqRlx3xgL9TGi+cbUZd2m7ihyNrNe8=;
	b=I1pC84x/cDZ0t9GoyNchKPLD5kHx6Fj1eVxkBmms8wr9nW5s0CXBllxgVVUvqhhhkA5m
	 gLfyfufeWbWSKUuBrk+8o8RCJe7IkYFi4FvDpFHPeDt962VjUtMJmBKv3YDPn7zyamXb1
	 99YXOiNUreCbINUjNDCZGinso2isDBDDQNsRxA5oQMbGT/kZp3AAprxsqQdfuidLh70zg
	 vJ8EsDUH511q+3bQMNT0Uzvsgs4PsFlemA3I1aCNURE6rOtzh2nzfaDPRxdw4R3ts8RL+
	 DSdG9wgzBo/ZE5uDITcr7RwNXTlmoIUVajnij7OV6qKedicIEkWDl24hzLgDW/1jcvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LM6krh6t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D42C606A682
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 21:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LM6krh6t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57721F00A04;
	Tue,  8 Dec 2026 21:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765630;
	bh=YBu5pyYUBac2dFqRlx3xgL9TGi+cbUZd2m7ihyNrNe8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LM6krh6tu6YQATwrdgM7pbO1shmVY9Fcx/w43t+REcfmhLg0q2lHVBqenGHQ0Avmm
	 yHgcZvwb92fFC+cVPXQCmGFBaxN1QHlynq3JrChScsurLILidM3RQueQ76cNriQeDo
	 fjoFjwAVJMCIA7ge/bgi9brK8YpNsYn8u8mE2uV3k+9hko2XgJ0JTHjCnl8jB91WQl
	 4NlnSMTthehw2hrKvYbYEDv85vckbNUa3sCSBjEQdYckpEL3UzPliAsPATXEZaNrS3
	 6pc8B/ezqJCjq1D1Z5g16alc3UqiOo7fH+XqCYBtw0KMxdjnbe19o4wie9RMQlitaV
	 Mx29CNdfgkukQ==
Message-ID: <sashiko-outbox-257517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] vhost, vduse: honor IOCB_NOWAIT on reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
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
Date: Tue, 08 Dec 2026 21:33:50 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("vhost-net: honor IOCB_NOWAIT for IOTLB message reads"): 1
  potential issue (1 Medium)
- Patch 2 ("vhost/vsock: honor IOCB_NOWAIT for IOTLB message reads"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nowait-vho=
st-v1-0-229d49a6e670@kernel.dk
