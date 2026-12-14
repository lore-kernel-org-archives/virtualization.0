Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229140;
	b=5WN2xQ7gFVbXSHcPp5TTnezZNOEtblnvt4biGWxFoLYUomOUloH6Amtn8q2+2kfJlFA+
	 sqL9SEk+DsI9GBxVJX1MOG6NMhUmE47dKrP8gct3bzb6qe0ExCg++yvjuywJXFuOSSyXK
	 N2XmuAV46FcXKxBqREF1q9K5x7DcWiWSpmwCOf2ZgUz48hTalao+DuSnIHoJLgLRMf77A
	 WmpcUsTHyaO5hLWbZZ+YEVqcxKk3/4+j40RzTMQwHLXb4yJpnvnTIkFVvIFtw8jjQa937
	 KWnhLsO35Os6qLL6afLCYyXYzmcc6SLoH89nIBcRjRrDt4EOd0AZ/B/nnh14MaP4oVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bvjh8wHhhAijucbL6aX9Uu/ysEEuqhwq4pXKWBSrabE=;
	b=u+QfKrIqyzkcMfDWG2c/aV8zk4ELdjHLZD3GUr0Vf2oVK5tbyvIdQDmDZip96sTtTGqU
	 qzhb9DQgEmBlPO1SA/6ysgaD6GWh7tLF346kIeHLReZMo+A7mV4fqEkisJSLfMtm++s0n
	 IluB0Mn3OIx88KhZbEnyGV/T1OLaEi89J8NTtCMzCZjow4292CyGBXr/KQr5OuaFw1g25
	 JNAhOgTTt8FvCmZoSVRwi8RavoclGNUcYpcxO+QrQBae6AtlrhIcPIx1r9YDGJz8val/g
	 U8/5NJJtpSnkJsblK3hdY89lC5vCLV5r9Hp9L3XV0ZCM73bD9Bsgi+pst+6nYDJZR/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Syfm4omS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26367606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Syfm4omS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A7B11F01567;
	Mon, 14 Dec 2026 06:18:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229139;
	bh=Bvjh8wHhhAijucbL6aX9Uu/ysEEuqhwq4pXKWBSrabE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Syfm4omSHOZcZSEmW+U+TcBWHOQAHcJpE0zgVIxSOKJmQQBJvzTA0TY5G0vb3sztB
	 vJdMZLDmXAzN2Nz1fzVBrQlJFCyMR7oYwCRgpPeC+3vLBtjOqKb+EhpBR8vqc1v24h
	 xwt047mQRx+Pflijc65LM4VgkSGIEczSLJjNTaD/4mDxmMPPnNiqm/kCKI1CjnDoMb
	 toOEn7s0+mslDwwNqukQiz32PrXLeIHEuapdajVeal7llxQ+EiUv/+2tM/UNbIwFof
	 I3FODFhXHGALvQWgpz82TUWTxMN6aQ/GOpFfJksvBwNDeR1v3pt5+PjwxfsJIhDjz+
	 mj4+M8FSjLH3A==
Message-ID: <sashiko-outbox-267900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 0/3] vsock/test: fix three bugs in
 vsock_io_uring_server()
Reply-To: sashiko-reviews@lists.linux.dev
To: zhaoguohan@kylinos.cn
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
References: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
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
Date: Mon, 14 Dec 2026 06:18:58 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214061241.8436=
1-1-zhaoguohan@kylinos.cn
