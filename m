Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613498;
	b=UB/codYddvLBW0BNX7dQV+SkGCAiPlzpRS/09+quSUhWtz05ZUv9Lcwxwb5FSHLnIiKW
	 7vBq8HZKwqWYR9pBYH3uwNrDqOSCR3+JugyP54UP72jeO8pPPT9HAMGwtxZr8L5xrdjoy
	 0bE08PwCbDYzarAlY7+f/4wugf5pYQFEYSWzYUYHnCmJNfDfu8wh6U33sxLi3D4qQjBOR
	 NdA92QFeRoNW4QhicyNAsezUX5Hc3nvNF8u6ReYRv11fvo58LEW+bFmR/U0RT3ISB1/xg
	 RKPCmxRxAWn21tbpHRK4YSOWpyzGRcL9G0BQHrzyfaAjnpMvdOOaWWqUKvuR9c5CBvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=idUiHutKahvaq3yCoOLACou5JtqWzAog1EdhgCYGp6A=;
	b=4yIaIWg+XOdK9/ZYgdYSRjTj1ihMkeNSiNVOBkW8d0KB2bOn8dLO68AFKrPhFxOmquTU
	 FC4GJgkTLzJNWw30uyjOBsKRthc1KhvanT3DqTjebqf8CJY3WVuZf2dZVOxB3kmWrIHah
	 2yJvBbqmfN6zMqQIXII723Xlj4TMk4e5AbODwZHFYs+lsOXvOhRxeVF1OmNkrRmGbEFpJ
	 ZmBFM8PWPrnl8klRFkeqQTrJDEeqVntKUnAOEaff2Z7X5fAaPSe/xQyzM4Lv1sCVV9i/H
	 xDeldbw1Ecs3nW95dYPlpZyUXpDWDzp2WpjZgt13PDFW40sfuZHC3q4GkOqJ99Uz1mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Su9HYO/A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2562E606A31D;
	Mon,  7 Dec 2026 03:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Su9HYO/A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACCE81F00936;
	Mon,  7 Dec 2026 03:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613497;
	bh=idUiHutKahvaq3yCoOLACou5JtqWzAog1EdhgCYGp6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Su9HYO/AIWzgoPtOU9Fv+l9ZpudD6A8SAyCePX1gMoWRBXPSgM3k6lb8lgtI+2Eqm
	 6eKxnFmqMnjJJQ42sPHBbuthper/wAhG897MOVcBzkAmsQ4cOPCWtM4kyxeP4og9lk
	 aeKUJhERV3J61WX9Cq8hpEJItcKfl7cgnqUw+Tvc10LpqNcJA0ZVUOzmSG0lRiFWHI
	 +BEMmyVm4CsEiNr7AVp9jRhPGVoWHi/XdknjM9sjxBjB3754bmtHsorhJ6otglkU/f
	 6RBWCD664v9JLyN7c1W0NfReQnjPS2+TK5MYQr6Gzwj+Xop+Yz/1YNQ8qUFXhBSMqf
	 6qfNMJbICoOlQ==
Message-ID: <sashiko-outbox-253195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 13/16] ALSA: virtio: reject invalid playback
 completions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-13-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
 <20261207-fix-virtio-snd-recovery-final-v34-13-819b5b30b259@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:18:17 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ALSA: virtio: commit message contradicts prepared && !preparing
  check
- [Low] ALSA: virtio: missing Fixes trailer for playback completion
  check
--

commit 89cfcb4ebb3aba991111a7509e009545105f4e42
Author: Joonho Lee <mynameisjune111@gmail.com>

> ALSA: virtio: reject invalid playback completions
>
> A TX completion currently advances the hardware position even when the
> used length is malformed or the device reports an error. Validate the
> fixed status response before publishing progress. Retire the request
> once, latch XRUN and schedule error delivery while preparation is
> active. Keep malformed or failed transfers out of successful playback
> byte accounting.

[Severity: Low]
Is "while preparation is active" accurate here?

virtsnd_pcm_msg_complete() checks (vss->prepared && !vss->preparing),
and vss->preparing is true during driver prepare and teardown.  Error
delivery is therefore suppressed while preparation is active and only
scheduled once prepared, outside prepare or teardown.

> Assisted-by: LLM
> Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>

[Severity: Low]
This fixes a pre-existing bug where virtsnd_pcm_msg_complete() advanced
vss->hw_ptr without checking the status or used length.  Should this
include:

  Fixes: f40a28679e0b ("ALSA: virtio: handling control and I/O messages for=
 the PCM device")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com?part=3D13
