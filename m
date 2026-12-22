Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954650;
	b=XxRjdQPdWG8iwiEcItJ6dqf7dTnFA6t9U0D+kI+JtfUwGrAqQ0BmpBbn81C0SYOlTQTe
	 z8m7WvCEKyuaYIgMqU14N6ZxoA+2Jz4g9JHpUPyE3yeaAxL7BH4G81Or1dk+voI2iUFuq
	 l9zcmhU/B+RRpad2Ofq4EZR8QWVK+EDA1nLrZZ+ij3IDKmEdeWkrX9jMKgu6pqc7xV3U3
	 Q0at4l+27nex6tWoEj5yq6oXFkLwrc6eeYtS3Qaf7u2oiEL10yZ6IMLPMXHRVrAT2XuBW
	 wCNlKbyoH9RYjjB7EVj8moq5aOKznLUe6diH/zRKZFAAEdjbRl6oLrHkkL8v+IhKijQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=okTml0TlDS6+73CvaiUtpbtgKsaZ6LBpn7z2lRCcfDo=;
	b=qhPD9zj1qVnF9jX/JL+qdvMeMHlAKkX7CH7W2SqQCZ4C3VrAQz5ddbNhaeOJixEtQ8ul
	 sjzKP3t4HYcYZKRJbn9YwFteMccF+MkE96Kz+aIIfzeBKYT4y8G63r0gZCpuii9/lyo5P
	 4vrljmxD6oB2y1FEZRsOevEZPuen6dIkylcxatPPoaLNE+e809N9Sw9AoTjJufd4O9dnb
	 BWhFZPS4jfi1SlLF3TGijqdio224YlyiJVFjECR4mKB4YTv+6sXD9jQHwmvnxYFibTapx
	 bec6ozPkyzuYI2n4VE2AuKBuBNQVEs6xcr2RDoXBplbFzWXtmUhIoYvyaGIPhCPdqiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENTEzaqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FFB606A31A
	for <virtualization@lists.linux.dev>; Tue, 22 Dec 2026 15:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENTEzaqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69EE71F000D9;
	Tue, 22 Dec 2026 15:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797954649;
	bh=okTml0TlDS6+73CvaiUtpbtgKsaZ6LBpn7z2lRCcfDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ENTEzaqIB4zSBjSiY/nO1EOMJRimG8kqjghC2Es0iqYUXEN5pgbMRl+dRgpsII0Rj
	 vn74mNpgJR/q54TMXBgDe7ZSESGJ6Cz34FdOGX7mCoh64YPn9DPcrKfyY51xbBvFBI
	 /nv78kYW7z79GZrYtC/FWy3IzpyLV8ZiO6JtAGPemJ2Dzv/PWUGU4NiNq5cFLeUHdn
	 8QxWkNzk2kAPt+EE9LkXsFGXWo9OF/rzmsjAESf956STDNthbc7hRNP9QJH07IEK2/
	 JHZACzhupYWZP/BoBS/S96oO5cFOS+i+mPpirzPs+4LKcXJqF3Ns58hblJiyyDtxYV
	 qITBdWmSEicsA==
Message-ID: <sashiko-outbox-284557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 0/2] virtio_pci: Lock admin virtqueue info across
 driver bind and unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahar Shitrit" <shshitrit@nvidia.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261222153907.3967572-1-shshitrit@nvidia.com>
References: <20261222153907.3967572-1-shshitrit@nvidia.com>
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
Date: Tue, 22 Dec 2026 15:50:49 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222153907.3967=
572-1-shshitrit@nvidia.com
