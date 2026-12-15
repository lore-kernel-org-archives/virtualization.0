Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323506;
	b=H+Jou8nK1JE2sN5LAqndqZlI+nXBoEcaeoAVyKAdHmNtHpft3205Bia+SYZntcHrT26D
	 2f+ibRDwm/2nPovPrMh4ymG3GxTrm8p4VNhPwEDCPWN2I3GBJtmgs0U+FM2MMcqoMSG01
	 vA31b1sZcH/+ZnY7nW26rphOac3U4Q8xL2xwTCOz/M6l1T9UA3Snxcj7hIW74TvsxO4F3
	 IbDMo5R8Zk4RbKKzA8TjM5DPcCF0F7HJietar1fGVkWJrsDEGh0sjW08JW6DEI25BN2KA
	 83I9ox5RKIcDEw4MzXafOUXr+aV58fWEGC/bUMDNJpvKb+e5UCuFRIwhvjScM+XWv1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p0KdPY0ylFvxL1Pacx7njk6O2Mk5eEwzllyjMWwDwos=;
	b=ooZLcSP3HQUFa1DbX9R8KEvxl4NB50/UIibmKWcnXj8DKQ9BE0Fu8s0G05zcGiP6lY0E
	 YXqpkkEwm8qyn9Mv/AqPro0Pt7+052+jJXSi/zGp6J5Zx87k1Vf/wqXg8DVciXYeAIvkp
	 D3bJOgtgS4j9tteZ5Cu6obMvD121gGI98yenudVoqBhQ9XxWyQ94iz+6Zu947psr+fd+N
	 l7kGhUT5fZrjS7YWbbkW2X04RKcTNHjysRrsXGO1wyX57R2yLnEyjKelW/lbtcu1VyF4H
	 r1DxYB28XCqpSsJsw/wcbh8tDtPUzjX5gjguFPSmB9J/0atTRpSl19/NyCBv3Lu2yjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbtRjR8c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23370606A339
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 08:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbtRjR8c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E6611F0156E;
	Tue, 15 Dec 2026 08:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323505;
	bh=p0KdPY0ylFvxL1Pacx7njk6O2Mk5eEwzllyjMWwDwos=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZbtRjR8cCEgNN5Olxt7SQqhSUKxlvd5vDTbocEfJXQPgq8MHJqAk/wMrKjDq/v5b+
	 cJCEGuEJnuiNfIxEnwDvBAldJWsbDOKbAQgja1fThGal3of/G+f7ZrhTltUh3saAhi
	 IX9i43zJf5y8JsZ/wpmMnZyr83vtqYH9jq2Znw10WS7aYl4NxTwxLZ4bR6aHAOqL90
	 RCbo27cARurZn+J1/m94a7LJZ4ewDM9ZGU7FLgaIkYBZ41ljfxuobqDCvE4jLbI3sY
	 r0QWxgmdgqBatMaU1MP7DcGvtyfQZ+BbRauFIDHZY8VQY92pm44vqQWQZpVH96oauV
	 z4grgxrIJnUqg==
Message-ID: <sashiko-outbox-270214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] LoongArch: KVM: Fix off-by-one in
 pv_enable_steal_time()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zeng Chi" <zeng_chi911@163.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215082615.3477299-1-zeng_chi911@163.com>
References: <20261215082615.3477299-1-zeng_chi911@163.com>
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
Date: Tue, 15 Dec 2026 08:31:45 +0000

> From: Zeng Chi <zengchi@kylinos.cn>
>=20
> pv_enable_steal_time() checks that struct kvm_steal_time is in one page
> by comparing PFN_DOWN(addr) with PFN_DOWN(addr + sizeof(*st)). However
> addr + sizeof(*st) is the first byte after the structure, so the check
> fails when the structure is located at the end of a page. In that case
> "Illegal PV steal time addr" is printed and steal time is not enabled.
>=20
> The structure is 64 bytes and aligned to 64 bytes, it never crosses a
> page boundary, so this is the only case where the check can fail.
>=20
> Use addr + sizeof(*st) - 1 to get the last byte of the structure.
>=20
> Fixes: 03779999ac30 ("LoongArch: KVM: Add PV steal time support in guest =
side")
> Signed-off-by: Zeng Chi <zengchi@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215082615.3477=
299-1-zeng_chi911@163.com?part=3D1
