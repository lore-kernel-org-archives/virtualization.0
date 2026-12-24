Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114190;
	b=sHxiqESBvsSQQdRYL7fzTa+l2BhhJgRkGTvdPXarO5puRnLaP80a4xo0EMFluAzqSQFK
	 +PM1kmQymEl8dyglDXrEXEJqTmtO8aIlU6zOEIz1kslqDGPM1HFwJGuYJgCP4aDJLisk9
	 ZIzxnAaTGWgpqIBZaKXvqScpjV3/MQO3sTBe5mjD7EaM+JcQbarNZnNw8NbBZnpYjyb6d
	 WGFatym703C4PxeIY2uAkVmPSBdi3OKxzeORE83qyiuEawwnhNHsMh8iSOUU8WtM4g/RV
	 ePwdee31L6j36u+F2/Ugh1nyGeJvYYnotUPgBTB1T1uONNAhDFOVDTMZgW7KHMYT+1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114190;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SviEzFNrEa0I1i4yUA22Y1tom1XHve9xIv/fYHjN6GU=;
	b=1Nue++3/tUY65iNCuK8NEAq9OElamE8R7AS3EXwv+4UzQU3EgBvmB6QGKwnXhu7PsPIP
	 kQJMxq1MnGuTgtaRLgvxDP1cnCcjMQ78WG8TOpAhbOHKa1sGQEgxuW47ZG8C9kW/4saQN
	 BmhnpdzGKt1/nI45tDvv4LpZbgihSdnMHda8nV/kwnY79TLneItItWzZknXS2kQvogsck
	 DqDbm1We7bYgB9ZLDckIbxy1UuK7/HcVX9OdNCG15JBqQtzknNpjQwHQNM3LkP88kUwX0
	 H+EfPvZGkoQbAHY5vZ7HNcXh9+W9BXj6TGdMOI1Tto72ZzHE90ABQj6DVsjkWF5+aCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSA0yPvb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC86606A337
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 12:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSA0yPvb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23181F000D9;
	Thu, 24 Dec 2026 12:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114190;
	bh=SviEzFNrEa0I1i4yUA22Y1tom1XHve9xIv/fYHjN6GU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jSA0yPvb394/EdUj0P0xGwC065YNavKypvQCjYcjeExZsgALnbSFxp4cy5EOnVfFQ
	 EAuIJw792HkrDsDdyL9gbvil5OzL/EBYKQDGTJUzsySaa+LefaitnNR38CmNDq/4Bp
	 U7zcdZazsTDgl7MTd+Q2ERNJZPSlYK6ZAGg8v8pEEtfT7qHyqlH8+sZWOP87hZ4afL
	 Orc9f8RoViTX1a9KvDYDtUrYSkwx2kyjgo9rUrzcumgRn5kHK2gMWTcLy5jWwpI8z5
	 Kx7WXkIt1URG3vy+OQTHlT6F7lmXf20ZaBY8dosD9vAo8WaSZ6mzTCnGjsELUWjoZm
	 53X3lyN5JcF2w==
Message-ID: <sashiko-outbox-287279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 0/4] of_iommu: add support for "iommu-ranges"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vikash Garodia" <vikash.garodia@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
References: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 12:09:49 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("iommu: Use resource_size_t for reserved region length"): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 4 ("iommu/of: Add support for "iommu-ranges" on a device..."): 3
  potential issues (1 High, 2 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-add_iommu_=
ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com
