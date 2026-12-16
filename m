Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439119;
	b=CXH04tusdkJfw6VNyeVmvkeJ0FBkUZMzK1U3jKVurKoBXNnNoZABiFUMNDHdL/I0dN4/
	 ICg0qHVaVPa4Ydhk2Kl+m2OlAI+8xFkdfvXAXiLC8URAXhNYcwVr0xjGccLEp4DTe4KPi
	 N7sypggt11AW0+2A9XV0MjPaaza4z01Pv/A2WfqMRPLYZcq+UPgQ11uPmFzYzcGyt7tgC
	 t7k3cVjT8bHaSZzyn1zPinKvoDi8d6JGWzfZPk2nUkWsSBL/O58syS+XfC0lcN3VN3BBy
	 G7V0KBx5s2PRxRWzg9mS7WWliZ11rIYlLwX3fMX1h6gB56hkjpr9GhqhwVQT+27rUzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/cgHvlEE7opbGBaq+9BDzBQLv/XV6sVsOWA7RgNuC20=;
	b=Wa8EP3E+GYra+ug/p9JB00CqjI+CeHeqyEoJQqNkhF26bMy0ysygPF1HCzJE/Eoit0hS
	 rA3QIpTKfv6mErycZSQqw09sSObX98twcYdBd0TrQ4jWfP0kD7vXwQkBpT46iH7BP8Mhr
	 S0svqHrcADXLnOL4pv+Lrdc0Ah2e2USTQ1EgleweTI7YRwYpucrZBs+Zl9xZIBkAGxh+X
	 ESaVBNj8NgQHL6GzGf6SeL9t8K/sYvMnudjnF71FsqsdUEqlRVWq/lpqrCKrYUyjA0cK9
	 /LRLzPapPRbkrKKJbriY9ZVnP6I4FQN716fTXg3JexvqfhrbZS3mBvlKVoc4WxCwRAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFSDieDD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388BF606A329
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFSDieDD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8AB1F0156A;
	Wed, 16 Dec 2026 16:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439119;
	bh=/cgHvlEE7opbGBaq+9BDzBQLv/XV6sVsOWA7RgNuC20=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jFSDieDDf2waSYAN3j5Np4UfNSGi0QdA9G2c/7AvHWMgjMQ2jkZzPSJlAxJJY6xCU
	 0MAlUcalaMufddq1l7Eu/DAgda0Q8DOHuEvY3o89RFDCOh+Bi65O7qf52ScKf0uEpz
	 7EWA9YIvntoySctUoy8Rs6Ildc4I21k8f8UlGZTi3jQjYu73HLuJMShOvTtQ9784rW
	 +nntfOhTmQycIhdGzJ2RUeznWtcz9CpcbezC2cHZePgPyMRTSt4KRcBB6ZS2gbS/0n
	 RfqnLsvUhJrhYxlR3zVBd2alwb8LJc5sAEx8kwW9EPpLj4q8TrakaopY5ecDm6m9Bj
	 deaObIeBSROQg==
Message-ID: <sashiko-outbox-273491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] vhost-scsi, target: validate T10 PI scatterlists
 supplied by the guest
Reply-To: sashiko-reviews@lists.linux.dev
To: Paulneja <paulnejaoff@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261216160533.26497-1-paulnejaoff@gmail.com>
References: <20261216160533.26497-1-paulnejaoff@gmail.com>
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
Date: Wed, 16 Dec 2026 16:38:38 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216160533.2649=
7-1-paulnejaoff@gmail.com
