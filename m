Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310361;
	b=ctIXFfqwHWNLdb9bOhbU9nHYy6f0VXI9Zkd708Wp3iJZhrgOR8mXfdn0W5ap5cJm+L/6
	 OQ3CU8xqnxG5VtoYWcGGKdpCfRdJCL8K61l15O5Gb1Swvmkvc4dHtBReIBM3yUIP3mWkw
	 DLdPAhnUWFQYbK6UJS4soEnSpd9dumTW8hCHTaaZML7inlDfkOnh2bOAhDYp0sXVVU9+g
	 srLpOppy41ZFTTBZdC4tONDCzVi5oJwp7F7hFtgiaHnzqyCgzyXwO8HPO7xvyLpTqYZ45
	 5wZHA7ILEfUDt4d19hFjjunct+lpulgRJ/twVxurPdWUoTMGUshdyZf1R3DpeGhKMvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DR7T+3/EXNOb340X9cUo1jMbR1EghcC6KBU7wJLCvJQ=;
	b=zQJNZLZ+fA/qOBNxHFdH8qleYm6CeqllA2acTYF5FWM9mjXvg+HjklhvXd+44681p/w9
	 d4jqy7lVknNf+vnl7vrDvs9tMKdqTiVC1ao8oruYQcTKn5NLEbBKVwCKbVbmjhTbEgmf8
	 YiIr3ryR/fLqKNoRBzJlysVMCb3Hfgydih+U5t9N3c+EwUrywQOFxgQNSQnPRfOkDWwbk
	 0QrgwWkm9fw5QBwGE7RkYcrugdXkvdd6Too61e1/d2I0/ZPS0yqx6FZG4vPVjIo1Uv5AS
	 5X3A3B8+Y+61qfHr7QtJ70MaN7H4QbLVqYE7gEQE4D4jJ0wotQNcLFzgRWbmeCGNGkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3rTaOSx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8300C606A686
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 15:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3rTaOSx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C05A1F00893;
	Thu,  3 Dec 2026 15:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310361;
	bh=DR7T+3/EXNOb340X9cUo1jMbR1EghcC6KBU7wJLCvJQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y3rTaOSxx1HCqncfKpa5Cum+ffAxaA64gJYz2unDTGvs4J7+kbMmXsfS0AYVb1y2i
	 CyIJGXnRIN3VURA0qj1F05G244q6O/+n5Kb0122CBi5vMzdYHWYB1iPU/1i45CuRc/
	 QgeleYJS30vU/IyACl9jWY1jCdSlguZbLJFQCY7xnQ19/RSHMC2A2wJq11Dy8m1AKH
	 epeFWTis59iYdRLFfbTZn/GpPbqC/Tda5xdTxkqFe5yj1EEqbcCRDqUPwOM8jZuiRr
	 uuZ8skz46vtlNYDCLIbbGDiAq7r714lmuXt11CyiOd+LhL2V/r39WyIaiEhB7FmTUX
	 GJN2hqIyvO/zQ==
Message-ID: <sashiko-outbox-248069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 00/14] virtio_net: Add ethtool flow rules
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahar Shitrit" <shshitrit@nvidia.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261202150502.3350030-1-shshitrit@nvidia.com>
References: <20261202150502.3350030-1-shshitrit@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:06:00 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 14-patch series:

- Patches 1, 3, 5, 8, 10-12, and 14: no issues found.
- Patch 2 ("virtio_pci: Fix sleeping under spinlock in admin com..."): 1
  potential issue (1 Medium)
- Patch 4 ("virtio: Expose generic device capability operations"): 1
  potential issue (1 Low)
- Patch 6 ("virtio_net: Query and set flow filter caps"): 1 potential
  issue (1 Medium)
- Patch 7 ("virtio_net: Create a FF group for ethtool steering"): 1
  potential issue (1 Medium)
- Patch 9 ("virtio_net: Implement layer 2 ethtool flow rules"): 1
  potential issue (1 High)
- Patch 13 ("virtio_net: Add support for TCP and UDP ethtool rules"): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 2, 4, 6,
7, 9, and 13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202150502.3350=
030-1-shshitrit@nvidia.com
