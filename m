Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795971181;
	b=hfSPx1j+jbZcJsslIqKmlCPywqHVe4Vc7qSQbzTTxEChTqjBvwchdOKX32PkPlz9Esfe
	 5YApHRzYtPdSWE1gbCWg4RzsdWS8aVZ5Hd/ebWZ9XH6UvLyNzFDgoLKt9X3DEF0iCwxuq
	 WAp7rMOB/f4Ab+uJhiPlRPC20XRTNOozDxjYOZ56oSn/+RTTM8MovllfHQEzE6s1z+VHl
	 XcIMiBc7IFdA6mvMDiDgWBAacYg+nh2mb9WjTfTsrlYqiIdMTeMX5aTmxnIi6UWnwLSea
	 WauYEFmIN3Sdt00uJuLOQ6knd5zKvMff8Abw7LInlC0J0Qy4tLlLURZuMxdfHMVCoJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qjAGtHKQdou8ZQGID8crOchiNypHS1eLEv5agLO2Tgc=;
	b=p41OBQwkV4LzJC+EKxjlT+WYtX+GEo1zczbPycXyxJwFcGl0VgbGeegRHVTTGn5WRqgs
	 5uRaqGmmu7JPBNIVQY60H0yEcAhjYq4LmghruHt7SUQ1c1WqRbzDqyDBeYz2k3RX+7U6R
	 GogohwmjY36O/4cMsn6o7os0ZGCukLo03vw9+HrKYh2KwNerojLWzzrb/dftma77kFt+v
	 0h93xywQsNJ7dbkCQzQzzjL2loZHt49YCf6EJmUjYOFN+m0nrfbdgKtS35Dng7M8KDMyV
	 0Y6iHxkxSo82SeCCWq2pk8pInwRK4E4g1568qJiz0tJwDYMVCQwvT2npM7TfO2uCu9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J14ieUM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2DC606A31C
	for <virtualization@lists.linux.dev>; Sun, 29 Nov 2026 16:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J14ieUM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64FE21F000C1;
	Sun, 29 Nov 2026 16:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795971180;
	bh=qjAGtHKQdou8ZQGID8crOchiNypHS1eLEv5agLO2Tgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J14ieUM6ektjmKRyLaSH/N5S+gE1qVdE/Z9IZ0h28aqzXvIZOVWDKh2eGMKzLgCOx
	 wmhsH/l8NKkuol5YqnOTQMo4ss5M4qd6u3kXE3ST+P8Wo7lhvrx12x45oNOY/2BuW5
	 AizR69WvaGrPUzuSnit9xFXbhAlH2buksmf/73Oj/7XvCmqeopTd4T4XZru2MecXTs
	 ukQpTa6VImv23B89K80oCatrfG0TySZGPpwo9JsiTbotkG32pVL3eKIvGKB+P4/Ydt
	 ei+R097Pejs7hjr9oAGVn5NvT8GYE9vgy6t8WsmdSWmQzUZV2jM7eHHGW0TTNEtwn2
	 l6A7xVEVGnNLw==
Message-ID: <sashiko-outbox-239816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC linux v2 0/3] iommu/virtio: Fix remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cam Miller" <cam@linux.ibm.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261129164704.279261-1-cam@linux.ibm.com>
References: <20261129164704.279261-1-cam@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 16:52:59 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129164704.2792=
61-1-cam@linux.ibm.com
