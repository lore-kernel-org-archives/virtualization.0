Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585680;
	b=Xbds9JCWR+e15qVohwiUqULfbyIkb5yxDj/WybynUdNox6d3NGCcdb0MB99ifzdR1PiT
	 8ktT6nd5EUxcdzGtrb+mD8dIHb2Jhem16zghnozGW6YLkSKr1KQ1MdqxRUQMIGhe75zMj
	 ICTOhQR6cqiDr/1o+wrCPkq+/bCadJ5P90/T6Bfsa7zwkhFST0Fi3lHWvbEBwmoG9oCct
	 mp2Gy8I0Eq62M5JEBxv9T6SKNJUk4ao+sbVvnkiNaKfaeqg1v2Rq8SmRoHbhBlj4yxzWn
	 VGTgIX41q2yan+nzLyG2YBXA8QSq2G8+h5jKInPRIap9gKzgsEM3dD8oKXacufSuN3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xtzJiwNB9TFsvczA+/4AgQI65c6VDOYzua6zj8Vxkzk=;
	b=zPBIgMZaOGUi8VmRjWCKEsF2l0OYhUKkwqL1HItX24bPt2Epb6wzAk9dSnhBQWDq7F64
	 otLiTTKr3OyUbY3yGVVIl7+zWpD26btUS2JBJaCQoPf/ktx8MtyL6fXaQ2KX0ckkrhOQj
	 rjHOGl9fpYDUkmfVZhd35bvpVA/4oAkLF/a5uBNzRVsY7Mc35cvq0Zh0uD3meSRSl5RNs
	 uoK0nTkwHvctW9+OUQbSSFclvvTcWZHkJmaofFbu/7S2RvP9+6V8xFJXWU83DvlXpZkes
	 NrO2Cbm6gQcq4lunnW/H1MhLzrNY2w7TJ6N0vt8K6m1vmqEBxjmH9yf56HtANQFOoOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J/cxZCxH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6774606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 23:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/cxZCxH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57E8E1F000D9;
	Tue, 29 Dec 2026 23:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798585680;
	bh=xtzJiwNB9TFsvczA+/4AgQI65c6VDOYzua6zj8Vxkzk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J/cxZCxHccp5BDByfu3/r2FS3dvsKatciTr1IBccDEfLoSswjYervWWaIpxzLnksC
	 TsmIQTC/Ico+rYI3xfvicWBCVXNckL6VOMM/miEqudmq64aazGemXLPjQGXCZPgTIU
	 6pGcevjShg2PbKpQT725ca+y61UYg2EoAtvLe/wkqj9PuWSHGqbdw8laPEtNWXqwoj
	 5obwmyczq79uVBTELxP4AGTUSFnA5ATgTuPuzKctOe9UdvNrR1FDqSSTO7CJXZ4eFN
	 8cudfR/p2a12RBygQ69sU8Wt7XXmJItK/5907whQ78+MI4pZLvFeODmcAgejDA802o
	 FK4I5zCYO3jqQ==
Message-ID: <sashiko-outbox-292162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 0/4] drm/virtio: fix failed resume and suspend races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229225139.3461470-1-wahidzk0091@gmail.com>
References: <20261229225139.3461470-1-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 23:07:59 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("drm/virtio: release the suspended state on unbind"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229225139.3461=
470-1-wahidzk0091@gmail.com
