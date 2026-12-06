Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565766;
	b=y08P1Zq5h1UXCee7Sf6Q7bJFTSG0iRDnNNT1XxwA2HKOUq7MB2mymcGICTDG7IXGsSEm
	 On7PEHNsxCVk9np4mFtZITZstxmEPuOrsNEbckeqABYroa4tjxicejvzmECsnDDSl/CTn
	 x0U3mX0dLFebSooZdi/vfVYpB3MFiG0soIploFyOzPvSgX17NfOc6DevILjEiPVPWqjAf
	 QAQMeEYNLVRJs+lhckxgy4EqQI1tvVVKVKmCVAwBI+VXWSCIbRA9Z0fg90x1iDki/SAXq
	 ZW5wJBTjKqzaEhHwMsaungPcFm84kV5/xISBNpUZcTyD2rtytHR3n76kE7/AI+QVnSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565766;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XCtYVWB+imi+2N/958SImf6PLlHj8PDO72bEX14fTKM=;
	b=dWIH6M31rA0+B9YBpw29oJSXI8SoBmjHpkD7gQZvgWiwaS8aVjgAMcj6K+2/l9Huiq9P
	 xocrLdRdikakgAMsXiBTLYxi+zjdHWVeWpRh1Vl1RJF/iPjjx9LAJfR1IczyAy15GIN2p
	 PbY7KaHZfvdpXzn4Z4dyVo9xrA8PJPS/FVDP4a/eCSfWNOynN+2oSF+swwggqXuXUhxGp
	 W+PiU3Zv2TXSE8ZfZA8BnycTSITgKIFeKlVY4Eu9uVFd3BQvJeKEAEBepvGl9QBNC+xfD
	 LgzkELyAf10UJZ6Hr+xXwMZY5QXyBKMMoYzhBwO0nQ74bodokRX3L7mv7tzJEB2BCJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbOJAqZr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA82606A31F
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 14:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbOJAqZr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A95361F0093B;
	Sun,  6 Dec 2026 14:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796565765;
	bh=XCtYVWB+imi+2N/958SImf6PLlHj8PDO72bEX14fTKM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VbOJAqZroUpQE8j17okxHKPpsOn1rG6saVIF/7wKlrX9ushwlk12N4BRek5xhkiyN
	 Zjeb7QoTKLmWg5zgq8KUjJ+gO0M5IgR1gMSbEnGb0lxgs8icP6vd8iw0fvmwXacxuN
	 olJ/1M+uX4X6BS2YRLZLfarzlIA+bNRSUp8TEEzrOfKxf3/tSEFmyKspsM7VwqNZU7
	 l51gipkAocTgZr6POA1zbwHpOOJqa0dhHsec+ChaOnf8kAL5wtVo6jtf8gCoB0MSHv
	 +cu5GhFlGSkFW7iP44EPCvXMDX0G95KuxNumMDRVLtgJlZNv/jRHySaUTUg9eNWIgq
	 N0wHkp0RBh+pA==
Message-ID: <sashiko-outbox-252465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] bitmap: add bitmap_all_set()/bitmap_all_clear() and
 use in virtio-mem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alessio Maroni" <alessiomaroni0@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261206135220.153130-1-alessiomaroni0@gmail.com>
References: <20261206135220.153130-1-alessiomaroni0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:02:44 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("bitmap: add bitmap_all_set() and bitmap_all_clear()"): 3
  potential issues (3 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206135220.1531=
30-1-alessiomaroni0@gmail.com
