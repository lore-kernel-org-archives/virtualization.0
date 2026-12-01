Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163878;
	b=fF+/o4F340vyunNbLuAYfZ0tdB7vwqNjxBtvAVdo97274E5OpAC0KNb60QznlL+0tIB5
	 fCU2PMZjUT9zKmnf3jgBW8j7CYKaI2UA8dGjETkRpX/T0t720NZn3uTdSluBVbiK0BfQh
	 4mhCgOTGsLnQpIncWEMoD5N2P7LEvp5bUoKht2L7SjQ+QYYjX+rptBtDQJJlYWOacJbCz
	 dtRA3x9BIvalxyf9vSSn7VpUAKPYsSoHGJbEO7wEvsCbJV6qUZcP0A1tcGH0YdSDckfWv
	 cTg52KRO3NcodsRWW6hGVbKJYLpHZYT+jmFRuIYJbtNIdO0d5VPzKmYQqiGdZJHd2+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163878;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zj+cML24BCmCdE/dk8AgdR2DWzhOqzFpH1RNkgYEpIc=;
	b=kCCvtI1PYhpUP6ESoPs5Sbv4sZKgdrzojdp+C3CJEsuKGegzD4CgaAzZQrf9/qA1uuiK
	 jqQFxxx+2CgGiYaNrGynvb0ec2uQ98fwtlhxASzcmT9pmbG+taBmfy3ItgvtSwhqffAlx
	 yyitnlAOqILNRPq3zvopH3O5v3AoOB4gbUl5vZdTOIz9PRdNnNdUoGQHHH+kSVosb03A7
	 YT+kSSoCzdGacqKXp8DjdRzp9K/40rK9YQOc/MlrH2ZY2irZxx3qoOwVQ60IF+mTxKUz0
	 GtoPHId/Wfz4Kk3y0x6Bz977o0b9u29zQ/mEVuEWpWlraIFi5vANg9bv/SrVUr/tSkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BktpF5ys;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1821606A325
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 22:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BktpF5ys
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 701231F0089C;
	Tue,  1 Dec 2026 22:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163877;
	bh=zj+cML24BCmCdE/dk8AgdR2DWzhOqzFpH1RNkgYEpIc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BktpF5ysGVHXD9wMkYZ1FdhqZSE7osG/v9CU/sTk9KOTQSknMhD87cO2J3PQOotZF
	 EanE3O1uZfE0v4nwdvHFsmBKlvc5EvIkoUELcvZoQXcL4IkygHGUhPS58fJZyyl7CP
	 ZE2gT0/MRdCAvLgHw+qXhOtxkfjyYygRs4xhNFm1BAm+ERw5M8cC7KH/AGGtNTqXUQ
	 0R5iYi8vzUdRF63TFmYEU6DdnbNhOgu8s/RdCiqkvEo9q1noAVAESVBTh3dgjaDybr
	 VUhymytrBQPAPQh976Xg9Up59WPCbb3f2fLZlxK7hIFQX9WigSalbqR5MbShOhgkgO
	 O899XLqKXQPyA==
Message-ID: <sashiko-outbox-244342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost: reject used ring batches larger than the ring
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: virtualization@lists.linux.dev, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
References: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 22:24:37 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

> A compliant driver never has more than vq->num buffers in flight at
> once, so a batch accumulated before used->idx advances never exceeds
> vq->num.
>=20
> Reject used count > vq->num in
> vhost_add_used_n()/vhost_add_used_n_in_order().
>=20
> Cc: stable@vger.kernel.org
> Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
> Reported-by: minki@morningstarsec.dev
> Reported-by: YanXin Li <fadouse@pm.me>
> Fixes: e2b3b35eb989 ("vhost_net: batch used ring update in rx")
> Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
> Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring ent=
ries")
> Cc: Jason Wang <jasowangio@gmail.com>
> Cc: Eugenio P=C3=A9rez <eperezma@redhat.com>
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/66327153423e98bd107=
78bac1f29c26ba633e02a.1796163071.git.mst@redhat.com?part=3D1
