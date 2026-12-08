Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752277;
	b=XrXCCmqyB3h534SZzVv3hwgmHG6ytWWUC0koln9nlyyViCstumKmosfHVWF+zS8kG+qw
	 PVRZX4saXFh4l3j+0wPWhNUbCZXNIW4YMozcUtUJDinMY8xUtPvuZ0UPx0l5SS5Ign+JA
	 Sz4yc+GWX3FDt764jKp+wLWSZRSsmtagjXoat+Xm30U7HMZNnSNjaR5PoH1uohtkKf8Zp
	 ZCsTJ6Od9MleYSYqOT7dcarOt4hmPKWJGWIWZlGWqm2MGiDlyypqD0SwEAX2rm/B41tuj
	 Jk6VJZiQpkoJUaI/WmRYEKM8QNjkAO8KwDf1uJBg8tY1xegPDzpTM4AH3qfjfS9pN3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752277;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j+W+TipkZIwD3+NrJlPaJedXYpLcw+hXrDgoTiYJOSg=;
	b=CNj9t+lT57ViY9txLLw1SnYSd3C6JVxB1PHgnawbLK+qOsLx4H7oCRykWDseUyUy91GB
	 b66RaGvdwJvTiE2E+EE8WYCViLFDyIc09QJO3qtPJBWmJDaWFhK0ed0y8uRBv+j2JE76p
	 pTsFfHx1DfPGW9Ke+yDm5za95wQYQxJbaa3CGBWI+34aTxrt/eNAkHtuGe03ZdserWjoQ
	 oIzqlsGXQibCe7SghG0RS0tR+lkZVwWsjLnm6RQIEVBja+XTfN4j432S9cKvaqHROMgu2
	 XzVvZwbpcKZRhG+vyW287X2Z+494LoBAYuQAJYc3rXdemTx38p/jyWnQwE5troc5UjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYkomo3k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2E5606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 17:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYkomo3k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A04D51F00A17;
	Tue,  8 Dec 2026 17:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752277;
	bh=j+W+TipkZIwD3+NrJlPaJedXYpLcw+hXrDgoTiYJOSg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LYkomo3kVe8/E+YgKYyjPI3Dl32B73gJtD/fywVhgym2/sVvGTd2q1E4130vzO0Dc
	 AMKSs+h+taZtg/UkQGRuYInckklfc6iSPxXkdunk7hIzPJEXqS1/Glni1WCia7QC7R
	 3yGYMwPWrEe7TBM8lhw7jNtL75Pu1jzltS2dOtxl3ySBp5/Hjh/mTh8j7kk7y/No0D
	 u5frG2TyiiSqkozNONPgHqBOdn2THPDlDMNLMFD3PIAjc4neOqPmejhC8YTk9GVI1o
	 jgowc3Z7Gz56YLSXBoRUCTCONSao4/TfcxvV1fjCHTOGwf4uqmxCyxHSrL8eWRx5H/
	 YG2wZr5TvP6rA==
Message-ID: <sashiko-outbox-257200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v12 0/7] more virtio-net csum hardening
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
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
Date: Tue, 08 Dec 2026 17:51:12 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("net: account for ingress-resolved virtio net hdr state"): 2
  potential issues (1 High, 1 Medium)
- Patch 4 ("net: resolve uncommon partial checksums at ingress"): 7
  potential issues (7 Medium)
- Patch 5 ("net: virtio: compute the outer checksum of non-GSO t..."): 4
  potential issues (2 Medium, 2 Low)
- Patch 6 ("net: add a sysctl to opt out of virtio net hdr check..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 7 ("virtio_net: validate checksum metadata behind NSH he..."): 1
  potential issue (1 Critical)

Detailed reviews have been sent as separate replies to patches 1 and
4-7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207.rfcv12.875=
94.0.zakinko@snowrabbit.org
