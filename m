Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995962;
	b=GSfiqb0axBIoaaatbIn52fO+dLn2Pv1uNFvZnCA4x6PchdwJnQF746BPkrp+LUIBGfQo
	 Uqu2QfL/56Nc6K1mSsTzqupOfTkScxdEodwVNTi9sxdwKFn3W3VQKwkXb34x/GKFd1GWk
	 e6djGvq7xUmpyjPkHuEv1HEJQ1S9L9VlVlxfX4DVJ3D4IEPQWtcgu6MUtvXIbyeFciEwv
	 x6RkV1H3htmaytsCR24UCeDssO94o9oYqs5YRJ41zVGfhvHE316hZb+XKq7E17ZNU1ct/
	 UxuH9BTSGymscG11w3vtlmgt9G6LZNyqkO05VjvfCFzJKDkOO730esOScXJdt11oj5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E1tPP1jp3vasjmRCXCnagbTq76HEeyd1NFX/x/WFjl8=;
	b=c3OOlnZoCZR4MPJAyFtdQkTwaFjTHavpXTO9uoNmTx1t7493rHd7jTMz0G/iq1OwnBXV
	 X8nM7oBKobgks/NgObt6L2el0061Zx9wesK6ondFGj2TYJ+lhEvP1foWAE+oK20JUsbJY
	 L/ZjVt7iWfiJ6Feg8LdUJcXEl4hrR+wQZVz38jAtJfbvvVDzK4Ny+mpU+nERMKVDW9xY9
	 Am8bWhlpmswyCzhHrttO1LecOZ1oGjKrRRYp33CT5de80RZaaXOO3+SxmA3nMwZze+iT0
	 txftY6v1ysld/neQlxbeAiZygmtU+O1R2heiolh6OfbaEY3VKHNktiIz5Z8Ue3FU16Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXvwOgy9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FED3606A31D
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 13:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXvwOgy9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 146F11F0092B;
	Fri, 11 Dec 2026 13:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995962;
	bh=E1tPP1jp3vasjmRCXCnagbTq76HEeyd1NFX/x/WFjl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QXvwOgy9oXiMYx8OJzytJN8svT+m/B5getDV8auzAmCtciIY9xNvt2x2IFnnoLz+0
	 eX4UUMIkNnRxL17KhDRvobRPbee28EMZ1XHkiW57TaMwpms+FEmoIIpzeRIqmoTwGx
	 Hk/NnhRWB7ZihtLN6P0BLYEGbnRILhaORz39IqIyY+eMQGFtUIEEtfMAY1V/9T7kuH
	 babwU4qHOrx9h3nFCoi2q9TaHHyHoz4zc7c+UnxfoB32n6GCGw/cZerHeLuTtrRIYH
	 5lfe9QAythBco2mKUctNH0Es071Sf4jgekFAGABFevTo8sMttsDmA/iarnUuQsk1js
	 oTnhJWIDOgorA==
Message-ID: <sashiko-outbox-263523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/11] ALSA: Fix USB, VirtIO, and PCI audio issues
 (batch 2)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211130835.3757133-1-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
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
Date: Fri, 11 Dec 2026 13:32:41 +0000

Sashiko has finished reviewing this 11-patch series:

- Patches 1-7 and 9-11: no issues found.
- Patch 8 ("ALSA: virtio: Synchronise message allocation and fre..."): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211130835.3757=
133-1-lee@kernel.org
