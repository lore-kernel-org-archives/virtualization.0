Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114054;
	b=403F2tnbD11S1OZDmD8ymDZ0ZaTo44XiJrNOeJIWkP2zRFavpFKFJUVuJ9bKwUuM+WNl
	 aGGTKQofpWjTe8Gycbhzf1IfiBu/CgJu3Q+oFV2l4ph5S5h2DCmQDE6UrKOscwjFNHCkH
	 ULvq8Ka8Jo/+WgupRiIzvsi9OrteVc7YoonyeZpb6SB5aZNdI/GwhtY4fmGHIbd3SS9T/
	 09kZNzngG36G9/YVoP0bwQBsvV0d+Owv1ZCr/igMRXKB0FCYnexdnqbLyLDYhP9dKbX+i
	 KUVVvWpPvsnuuTqu2OsgamHOmQxOcPP90Pdq3TXLSJRQ4PnFV0gE1T1VXpo7C1ynbEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114054;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=TWRUKh1UCZhwjnNdkhNHFWk1/BKT5DU6M6/gJrLcGBo=;
	b=3F2ib+N6QMRcWcTMjEnC2OisfHdWc71Rl7k54zBd+osvvBfqRyvsh58rayezJ/u+07O2
	 WHIOiqAdysZFVa9h5wb6cBNc4S/Ns84S5HZt09NDuXf+9SdkMIVrzXN7ZGb5VxUqgZ57e
	 +CSJdNyjQI4GKMLFYdmD7XQ0dNQEohttWf1ZxKO+QDzYiPIbs39Hl59sjePO5kZ8gZWcv
	 ro90aR/BwgrzEAUdRKnjdo3IolrwPnIUwbQB3sn+0AvRooaZ2NSohc3K3WQ1V22kMXzfh
	 OBqI0cACmDIvVuc+skyXt/tie5zOQ0nFssszul8AQ7XXa0aWKw9Hp/0rQfqbzNspBcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=Smj4GOem;
	arc=none smtp.remote-ip=79.135.106.30
Received: from mail-10630.protonmail.ch (mail-10630.protonmail.ch [79.135.106.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADCB606A325
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 08:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADCB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=Smj4GOem
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796114049; x=1796373249;
	bh=TWRUKh1UCZhwjnNdkhNHFWk1/BKT5DU6M6/gJrLcGBo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Smj4GOemXNjWYNRAocHNazY8DN19wmD4GCidLQr295xXaXclem9pWt8ufK6lXFy4s
	 9T0lCDZXvFpSDikG4Btm49ZPDOAZ0zkwkS27M2gDgeUCsjTsbNHQGO/XGAfm93E2no
	 eH5KisqjVr9wP0bdtrMx8z/4bo1i+wtiULfYae/unVmKHsxJs3qgLXkeb9gvFHdGxt
	 dQ9vEuog8QwjEXsVcLM3SA7P1mCHBAzykuCcEU2IL+lXDc5UZ2DZJuDpf1mPlUBvpO
	 88uebR+hRuu/Ve2t6P4RThnpfSO8bwU2qOVGa/JjXpXkV9VGbbqwn95m1+d4YzJ+ZQ
	 Ho9KMHj6hhyVw==
Date: Tue, 01 Dec 2026 08:34:06 +0000
To: Jiaming Fan <fan.jiaming@hotmail.com>
From: fadouse <fadouse@pm.me>
Cc: Eugenio Perez Martin <eperezma@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, virtualization@lists.linux.dev, kvm@vger.kernel.org
Subject: Re: [PATCH] vhost: mask the in-order used-ring log cursor
Message-ID: <nbsVzbHSZpidgv7GBCVhvK9gDsTEjKwwdeWY1ilRfxNK9mISRTwkJ-dOd8uricnJRTpHV1I4mbQzCbDbAD2vTsRHSlyzxjAqjyyjp4kvNE4=@pm.me>
In-Reply-To: <OS3PR01MB10251C57E853D892F935CB854E7412@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <uD642sRa0jdIPD2nCoKzjJDfS2fpCefT340JqjRvOUyFkoXpwNAAabmjwSltui9-PD1DNwFJrw0xrsZqbYKJ5x3fraz9Wv46l3OrkBVA3vc=@pm.me> <OS3PR01MB10251C57E853D892F935CB854E7412@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Feedback-ID: 173252840:user:proton
X-Pm-Message-ID: 0525acb0a933c3fc45058408f10aae072b257061
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------b590496bb456ef5a583bef311eec800cbaabaf951b452cf931a0674198a2c82e"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------b590496bb456ef5a583bef311eec800cbaabaf951b452cf931a0674198a2c82e
Content-Type: multipart/mixed;boundary=---------------------455c6da90236c2fd4ac60acaf9c7b980

-----------------------455c6da90236c2fd4ac60acaf9c7b980
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

Fair point =E2=80=94 capping get_rx_bufs() addresses the RX source of
headcount > vq->num, though the two loops in vhost_add_used_n_in_order()
still shouldn't wrap the same index differently (e244725e86be already
masked the publishing loop for TX, where vhost_tx_batch() can still pass
nheads[0] up to VHOST_NET_BATCH on a 32-entry ring and only avoids the
logging-loop OOB because count =3D=3D 1).

On the cap behavior, with quota =3D min(UIO_MAXIOV, vq->num) that's right
for small rings (vq->num <=3D UIO_MAXIOV) assuming single-segment chains:
hitting d =3D=3D vq->num before reaching quota still rewinds and waits as
before (and multi-segment chains hitting seg >=3D UIO_MAXIOV still bail
out with -ENOBUFS), whereas reaching quota with datalen > 0 takes the
UIO_MAXIOV + 1 overrun path and drops the packet (which also does a
1-byte MSG_TRUNC recvmsg into the first rewound buffer, vq->iov[0]).

Because of that behavior change on full-ring overruns, keeping the
one-line mask separate for stable (zero change for conforming guests)
seems safer. I'll send a cleaned-up v2 for the mask patch shortly, and
I'm happy to look at bounding get_rx_bufs() as a separate follow-up.

Thanks,
YanXin
-----------------------455c6da90236c2fd4ac60acaf9c7b980
Content-Type: application/pgp-keys; filename="publickey - fadouse@pm.me - 0x99485AA3.asc"; name="publickey - fadouse@pm.me - 0x99485AA3.asc"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="publickey - fadouse@pm.me - 0x99485AA3.asc"; name="publickey - fadouse@pm.me - 0x99485AA3.asc"

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tCgp4ak1FYVV1T01SWUpLd1lCQkFI
YVJ3OEJBUWRBdG5ZbFN6SFRMSEEySXp1TkUxQXk4SnJLVUN4NmhQKy8KdGM0TERYQ25yZXpOSFda
aFpHOTFjMlZBY0cwdWJXVWdQR1poWkc5MWMyVkFjRzB1YldVK3dzQVJCQk1XCkNnQ0RCWUpwUzQ0
eEF3c0pCd2tRdVoxZ3QrWG0yWFJGRkFBQUFBQUFIQUFnYzJGc2RFQnViM1JoZEdsdgpibk11YjNC
bGJuQm5jR3B6TG05eVp6bTBCcDNlRVhSV2tuSWdDbFd3dmR4Wm1vMVhuVmI2RmthalhUVk0KMUIv
akF4VUtDQVFXQUFJQkFoa0JBcHNEQWg0QkZpRUVtVWhhbzNaL0FuQkk0TEJZdVoxZ3QrWG0yWFFB
CkFMcTJBUUQ3OEs2cGVkU1gzbGROeXFkM09IMXVNak8zdjdMWU1oTytsN2NuU0xXckVBRCtPQ1Nx
MTFTZQphS29ic1ZHckxlalRNc21Nc1BCOGpueGZpZDNoQ04rcGV3VE9PQVJwUzQ0eEVnb3JCZ0VF
QVpkVkFRVUIKQVFkQXdYZHpWSXFFSC94OEhaalIvUE90MkFpRmJFbTZZcVhYMmoydjJpS0RzUU1E
QVFnSHdyNEVHQllLCkFIQUZnbWxMampFSkVMbWRZTGZsNXRsMFJSUUFBQUFBQUJ3QUlITmhiSFJB
Ym05MFlYUnBiMjV6TG05dwpaVzV3WjNCcWN5NXZjbWRkS05RWURGV2NFVmQzeE9IZVFwNnN5bjc5
TkZwTnFrSHoraXpwSUxCblVnS2IKREJZaEJKbElXcU4yZndKd1NPQ3dXTG1kWUxmbDV0bDBBQUR6
UWdEL2NJSjA4OUprbm9nVHM2dnZRWitKCjNMUklEYUk5K1FtK1Q1cU9tTms0eVhFQkFMUElsSkNT
OGFoNWRCWVphOUwrSHFqYkRtZVNnRG81OHVTeAoraVd3KzZVTAo9TXVzVAotLS0tLUVORCBQR1Ag
UFVCTElDIEtFWSBCTE9DSy0tLS0tCg==
-----------------------455c6da90236c2fd4ac60acaf9c7b980--

--------b590496bb456ef5a583bef311eec800cbaabaf951b452cf931a0674198a2c82e
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsOhmIJELmdYLfl5tl0RRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmdRhE73aOmmdbO5fBJiB5LMrnwqHDQhZPoQQuIX
XT65HxYhBJlIWqN2fwJwSOCwWLmdYLfl5tl0AAC3LQEA2mEeA4m8DHDXpSpz
7ZFHzZGsOziyE7bg05gP/WM3WqABANHLK6npNXnGQ6n2JJnWkVwkKXwYDtN3
P3udSN4Qy0cN
=fE9A
-----END PGP SIGNATURE-----


--------b590496bb456ef5a583bef311eec800cbaabaf951b452cf931a0674198a2c82e--

