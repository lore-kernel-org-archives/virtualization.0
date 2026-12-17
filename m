Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502820;
	b=M2ySDOnbaEhrLN6naMkoRESaXSYIG70RT9GPrnKwxqL5YyUi8694IobqaoMS98SkHV/3
	 aAD8YvnB6TkaObm+bsgtWBZgcGzmCCXZ7mDqLA1yRfBy+mgLuAU0ogW5t5gtZ/H/41BV7
	 0yrszIQBL8WkN/K7R5ngBd9B/ypt0ozSTGoeV1b+yP4TnZimlzstDOlyJM827eiNyjzQZ
	 qZESHujZKDklWS2cAUCoekXx3bs6TLZEw6XOdFva/F29eHXQgk/BtTC8C6U37OVaY2fsZ
	 d1+VzaiEnjc4d4CibsjtDm/kg4MlgC4W7s+rzA9W0nAPBec3XZ2GQ7ya7LL2CSBY2AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iFWFHzfcQHHc6JQVyv4BKSgGb9DcVZl9K/RYd2kpAWU=;
	b=eBYrSoA8AVxXvQxbJHtCaJ5c9ABVra/COwi/lhAQIaOqZeJnI9GRlUm+NPoEiWHTIF1d
	 dZEJZO8cOcRlZpbSjxK7eniwgFGitpBeZV5bY8AF5SOLet3o2Oc3O2jreAMsOZJ1XnFH0
	 tl4umJl7gns9v2zPptqAZsd2ddmq+m1JWe15GJvkL9hJT55qP5BlJnf3V1jDnENntHBwb
	 1I2dPOrkFoWvagZCdLHlxmmvWIQXo5aDmxDkC7l896sB1YYRkM5MSWZQwJCuW9NnO0bM6
	 mclFkJWpcurY3vqM/C33eg+RrZVCG/oXO5ZkpeLVr5XOwughKeYJo1dQW0Akx8aXxBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAgDnE9p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C38C606A6A0
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 10:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAgDnE9p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03B4F1F01569;
	Thu, 17 Dec 2026 10:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502820;
	bh=iFWFHzfcQHHc6JQVyv4BKSgGb9DcVZl9K/RYd2kpAWU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZAgDnE9pF84yJGovTmO8YTw7UbEO/P4rNVKEB4FVy4rEKyvVmp5jOkIZxRtBi5s9Y
	 hUOrM3weHrqN5AXUW1ee8ZUwJxDAtGU7knapEMt6oahEOE7TQGeU6wNEAWggZMy5zH
	 fyx6xHLp7dspGidAKeg8Phm2Eyy1+Ooozvgvk55FymENoCT/cK1xZgBHD/T0AlbzS/
	 9FoLoJ2WkHD+3/J5HevpzJpQdTCWDhbmorbFzawS6C6Z79wihlC5wZMNeTdu2i3Lui
	 ObKthHxfoWDsm8JxXadk8L2A3FhX+dFoxwhr0DAR0SVjZPszIZQDWohd8tmsLQLHgf
	 fJlpyC1+f6zjA==
Message-ID: <sashiko-outbox-275013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/40] nitro_enclaves: Add support for Nitro
 Sandboxes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:20:19 +0000

Sashiko has finished reviewing this 40-patch series:

- Patches 4, 11, 12, 14-17, 19, 23, 25, 33-35, 38, and 40: no issues
  found.
- Patch 1 ("nitro_enclaves: Allow the CPU pool to span NUMA nodes"): 1
  potential issue (1 Low)
- Patch 2 ("nitro_enclaves: Add NE_ADD_ANY_VCPU"): 1 potential issue (1
  Medium)
- Patch 3 ("nitro_enclaves: Expose CPU pool state under sysfs"): 5
  potential issues (3 Medium, 2 Low)
- Patch 5 ("dma-contiguous: add dma_get_numa_cma_area() accessor"): 3
  potential issues (1 Medium, 2 Low)
- Patch 6 ("nitro_enclaves: Add NE_ALLOC_MEMORY ioctl"): 8 potential
  issues (3 High, 3 Medium, 2 Low)
- Patch 7 ("nitro_enclaves: Add NE_MEMORY_SHARED"): 3 potential issues
  (1 Medium, 2 Low)
- Patch 8 ("nitro_enclaves: Add NE_ADD_MEMORY_REGION"): 7 potential
  issues (5 Medium, 2 Low)
- Patch 9 ("nitro_enclaves: Document the memory pool"): 3 potential
  issues (3 Low)
- Patch 10 ("nitro_enclaves: Add NE_CREATE_VM2 with a launch flag..."):
  1 potential issue (1 Low)
- Patch 13 ("nitro_enclaves: Log a reached device limit at info l..."):
  1 potential issue (1 Low)
- Patch 18 ("nitro_enclaves: Donate memory for the slot pool"): 2
  potential issues (2 Medium)
- Patch 20 ("nitro_enclaves: Add a helper to grow the slot pool"): 3
  potential issues (3 Medium)
- Patch 21 ("nitro_enclaves: Document the slot pool"): 3 potential
  issues (3 Low)
- Patch 22 ("nitro_enclaves: Expose slot pool state under sysfs"): 6
  potential issues (1 High, 3 Medium, 2 Low)
- Patch 24 ("nitro_enclaves: Add NE_ADD_DEVICE"): 5 potential issues (4
  Medium, 1 Low)
- Patch 26 ("nitro_enclaves: Donate a bitmap page per multiplexed..."):
  3 potential issues (1 High, 2 Low)
- Patch 27 ("nitro_enclaves: Dispatch multiplexed interrupts to p..."):
  4 potential issues (3 Medium, 1 Low)
- Patch 28 ("nitro_enclaves: Add NE_SET_NOTIFY_EVENTFD"): 2 potential
  issues (2 Medium)
- Patch 29 ("nitro_enclaves: Report the device's info notification"): 1
  potential issue (1 Medium)
- Patch 30 ("nitro_enclaves: Count multiplexed interrupts under d..."):
  4 potential issues (3 Medium, 1 Low)
- Patch 31 ("nitro_enclaves: Map the doorbell window at probe"): 1
  potential issue (1 Medium)
- Patch 32 ("nitro_enclaves: Add NE_SET_VRING_CALL"): 1 potential issue
  (1 Medium)
- Patch 36 ("nitro_enclaves: Add NE_ENCLAVE_PCIE_HOTPLUG_MODE"): 1
  potential issue (1 Medium)
- Patch 37 ("nitro_enclaves: Add NE_ENCLAVE_CPU_OVERCOMMIT_MODE"): 6
  potential issues (3 Medium, 3 Low)
- Patch 39 ("nitro_enclaves: Add NE_UPDATE_DEVICE_CONFIG"): 1 potential
  issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1-3,
5-10, 13, 18, 20-22, 24, 26-32, 36, 37, and 39.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com
