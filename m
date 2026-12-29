Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582346;
	b=N8HdrimZauBTKI9vRLhzJKB5diDYS0QKqnJJLLaEYF9aRUG8OD1dv0vRrZ0O60i+COrM
	 y5bLPPAv4YYrd7TQAiNe7Ed+eY0uIO+Bmduge+Oj2ibO7zekIPs0ILU4fVhuMhhZxQT6n
	 2/2ZahzCLIB6JdrcIogJ2B2DblBbeEWsiBUcprYWx1HCAlnQJQy/bIGI1/JAHSysTuRm9
	 XOPffJCDyuCfbkn84Y9qnDVH9v8roSihd64BzRElKeARFApPSac4GXCkJfBkY257XRH6N
	 qLMZVxUVlHWaau6OluH2OT0SPqV+cniS4HS+SXtkSh15HMGLiW5610XkaYeSG1pwZCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j2WuSuA7/zGMpRWWBME27owttn8kJp4bGLpjiFxkrqg=;
	b=i7r4YQzyaB1Q3MYJrWjiHLA+OaHx1k9JnkAJPqHktaEOlptvTNoABtoUJ6E/F0jLi59g
	 WrnCIreNiwca2qvIMlsvjuro/7edPkjMVYXJdOPm0IBZrlDo8KI4S/Fh1JCit8GHe6lDC
	 eRACu5gOoJr4nWnoqnJNkOOoiUCdEO+UFWQdhypsLybcrYExS1SJEKyRYbaFhaCaTz3Q8
	 B2QtvkX3IGWSPF7sVKrls+ZGTFxYm8+cHFZ7YwzhbS+n4JIwD3InrFFH48GN7Iur46vcA
	 cxiyumUiX3BoNVMvw+b7Eh8f+YnJkf7hOxpOqst56URut23rCVeQwtptNd6daluzMVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIgcbGE0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1D4606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIgcbGE0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222101F000D9;
	Tue, 29 Dec 2026 22:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798582346;
	bh=j2WuSuA7/zGMpRWWBME27owttn8kJp4bGLpjiFxkrqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VIgcbGE0F3sY+u5oYqoU8c6qRqGAT8QWfP8LyLYNiWFenyhML2JKyAQVKB9n3NIGS
	 jeIy6SLd9IFpIByGwcSJO+JPscltJ/6BBfOEzJxVa9y63A8EJQzL1dcb/yqpOhpWKx
	 Qbu0B/uMiQ+Tkdch6tIR9q8lMaIjChVw0W55Wv9ojNTlLmnp2HJos1MUY41SuNGMJt
	 YAHkMXSDHwPDA+O4v6bBE+OgR4I0rDaItlIzpV3iGPh/kxUXpcFZtEruOzGMogxVTg
	 dOtGEkJN8fu7uheXQbQN3dJreR296A1FQmwjuiruNbHms1EKHQlZoUf1Ti4KW3MtBS
	 2PsHjd4DCk/RQ==
Message-ID: <sashiko-outbox-292125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/4] drm/virtio: fix failed resume and suspend races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229215320.3412961-1-wahidzk0091@gmail.com>
References: <20261229215320.3412961-1-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 22:12:25 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("drm: release the suspended state when the device is..."): 3
  potential issues (3 Medium)
- Patch 4 ("drm/virtio: fail ioctls with -ENODEV after a failed..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229215320.3412=
961-1-wahidzk0091@gmail.com
