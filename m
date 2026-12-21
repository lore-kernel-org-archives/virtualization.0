Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818140;
	b=S+INEGnv6mUUnyf1QUpmz6JWfTKpJIGekpUwfT6MEqFx6jpf3BSz6av5BZMZN+CCYbJ2
	 Unta0ULu5nDwGxXKGoUOzDq1O5EWwVtCuKesZUZG4mWi4gQgxUT5Z96lk9AJh7i5/21ms
	 DVA48aRl5i8AIoomM+gEbZ+PKxFiJsPwuFCEBnYXuIRZewemCeGu45AbgHf/8zx/WvK84
	 i8JJf6e9Dx81fgpg39/nKiL7RLWecVfLO9XAZ+BGAVkSF8kEckttVFnJ0cZ68L33KMQw9
	 iiCpLkAzm/AycQcd5aJakvgTvUIxH5m8/8tYmeB38MS+zQQvmMgLfYkedTNmzxAYftA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uQzP1xLgfmyQ1Qv84SGylb6ZLCG7o6P4D6KoKcaxZug=;
	b=UTbpUv/XnHC5a8yD36wWY5MmNYiEtmAcOQcAclWUWa06alPM1e1SJjw6Pm0itCS9LG1W
	 zVaAsUkCKVYdxJL4HBT2QYobvQxBs6oKyXCM+Gta3RigRuA3Vb/avzV21HD266dz1SqWn
	 cKILLrNQ8uSscXQpf8SP9rEiCZ0BIy/3Ja/tNX0Dtfcem4QINM4SAe+cQXKFQTo4nnCSY
	 WRLT8pP9y0cwYtLx+dT5kDS95pziaaGSdropHF4wNpCqLU6wPL5SfEnzTb2a35xi9bsrl
	 ibxjH/hzXQkMgFcK5S/j6KSCnmR6g3Nza1LkqezZTNQ/sjCKJClalUU+I7r1pw0iz+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXxFMtX3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA45606A336
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 01:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXxFMtX3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A221C1F000D9;
	Mon, 21 Dec 2026 01:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818139;
	bh=uQzP1xLgfmyQ1Qv84SGylb6ZLCG7o6P4D6KoKcaxZug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QXxFMtX33qIL1bDEcS4VvPZ8tcIgFZNea1puMrLavSFtXYBGdTkDwDr+4RVSoY1zd
	 /RSKGzUPSeqtZbm5QOnOtdYQ4619yNoMvzRO/5zPq3AFTy9o+sNvYev6xW2vibbefl
	 fM+ESx3z+ErWgRYQWXoZC3CdeLamZotKy2t2i5K7E/3VVSoK8bpSSPe5MJPHmqnVTQ
	 0BPRJQQchVfUOJzzfvlfHK4bOEKHdUW9VqJqS1M1WqxFxKDEqIMFu5EgquujtbopqA
	 8UDg4dQ78TR5t7swrFvZHOY72rV7kvJbChF+FO7NcQp2sBdtZL1eOHmfONcHBobVbe
	 1UzaUZO6mEbVg==
Message-ID: <sashiko-outbox-280843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v36 00/16] ALSA: virtio: preserve PCM progress and
 recover from late replies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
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
Date: Mon, 21 Dec 2026 01:55:39 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 7-9 and 13: no issues found.
- Patch 1 ("ALSA: pcm: snapshot software parameters under the st..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 2 ("ALSA: pcm: preserve pending sync_stop requests durin..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 3 ("ALSA: pcm: report partial progress without ticking t..."): 2
  potential issues (2 Medium)
- Patch 4 ("ALSA: pcm: let IOCTL1_RESET finish the pointer rebase"): 1
  potential issue (1 Medium)
- Patch 5 ("ALSA: pcm: handle a rejected playback START during d..."): 3
  potential issues (1 High, 2 Medium)
- Patch 6 ("ALSA: pcm: allow indirect playback to reuse a pointe..."): 1
  potential issue (1 Low)
- Patch 10 ("ALSA: virtio: retain queued messages through device..."): 1
  potential issue (1 Low)
- Patch 11 ("ALSA: virtio: validate PCM transfer bounds and retai..."):
  1 potential issue (1 Low)
- Patch 12 ("ALSA: virtio: retain control payloads until completion"): 1
  potential issue (1 Low)
- Patch 14 ("ALSA: virtio: serialize PCM recovery and account for..."):
  11 potential issues (1 High, 8 Medium, 2 Low)
- Patch 15 ("ALSA: virtio: reprepare capture on resume for Apple VZ"): 6
  potential issues (1 High, 4 Medium, 1 Low)
- Patch 16 ("docs: describe virtio-sound capture and reset policies"): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 1-6,
10-12, and 14-16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-virtio=
-snd-recovery-final-v36-0-7d78a4654466@gmail.com
