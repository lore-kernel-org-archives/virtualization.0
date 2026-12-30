Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612250;
	b=1SXAGMsB95YKxxtWyNGZ/1ZBpfaIvNKQ19xpgnEOUmGdvF0Iz9/ZQabs/rfDyLSX9YjG
	 3pkdc4AXXZvMPqRXOMi/YnN2lCoUUCCKA0whpjmdF9ltBkd9giklseWqD1yoqegl2qKDl
	 pjGXUZrK4/wbRg1gQoYylkVrH3cfbxO6ajWQBHPUfkB0+7L4/RsdSSzmUG4VElgExC2wv
	 z88iUhL1PAsh26tCCkp/+3GczOCRPsAehCJiC20wZBOM7vVF3I38hyRNozhuyUuiv7hyE
	 ZbQOXDGZ9YGOjV6ezhf5vJQRKxOPlS9Z+Tbdk7iVFPPakAtacrRt2jRgt9ML9fQBeLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612250;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ol/v+/KTsEw/QngRT0yUN2BYQltJSKHV7Hd1mHSLHuU=;
	b=4S97vEUVAWC9ND//wsI/mFSsKZDBp3wcuhWkx+tn8JQ4fH2o6N+A8SJOm7EA47lhhkpu
	 gvCEo+aYJWvkpXM/rSXe/o6Gr2WWDxKdsJPwKnrDRjb/gHQKephnp4mhzikwWrwKO39ZP
	 wwMlnuB/QrBii08ASFNmF/IhTMuYlZB/Bqa7LeH12ZpM79RjbSWCZ3ZMN04olj75+nyVP
	 EcizeX8KvJU1nLL2HAviqj2249ophXPIe06i2kBkbj44XO2MJFazVfiahcuw0Zp+gCwqR
	 IypuRUZ7ncbn5gFZTnmZKqqioGWx1bgsZx2H3Rw1M63dMonZzkkXYbell8JpOv7PanQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwGq0M+i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAC5606A31F;
	Wed, 30 Dec 2026 06:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwGq0M+i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A8C71F000D9;
	Wed, 30 Dec 2026 06:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798612249;
	bh=Ol/v+/KTsEw/QngRT0yUN2BYQltJSKHV7Hd1mHSLHuU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iwGq0M+i52YEk0m2YktPNPT0blkocrIp6pxQPwAyvY9sWaCGFRil5Vd5vgYKRzSt3
	 BNwyW9WRT6rM2tKe9bruam/FdNIs9OfeZyg7k5BMIcUTWvhA4x5vSM5qOFA5GtU+SN
	 R/fCWQPdpJCKS1Aj7DyFsDoOOzU9zBEn8+6aizSV+jM19i+7UHytL8EwQzYGrCm3DT
	 Wxw2b0CrOQK7ghSC64tm8/zhjXoCJwd2HB1WTVsV6H62Hm3NzKX7tsMls+uUP35EDT
	 c/FA5OSdfKZTx9gXKZ8HsW0TFYQlpRzVZ+g5EWcR1huMpSMgDGjqCGwU7Ne1+mKC5L
	 egy1bnIBeTGFw==
Message-ID: <sashiko-outbox-292354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/25] dt-bindings: virtio: mmio: add iommu-ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-2-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-2-a036104d5bbf@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 06:30:48 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: virtio: unprefixed iommu-ranges defined
  privately in mmio.yaml
- [Medium] dt-bindings: virtio: invalid parent-bus cells and translation
  in iommu-ranges
- [Low] dt-bindings: virtio: missing dependentRequired linking
  iommu-ranges to iommus
- [Low] dt-bindings: virtio: mmio: missing inner items bounds on
  iommu-ranges
--

commit c32e7d1edd838b0662d60b3e894adcd226c72775
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

dt-bindings: virtio: mmio: add iommu-ranges

This commit adds an iommu-ranges property to the virtio,mmio DT binding
to document usable I/O virtual address ranges for devices behind an
IOMMU.

> diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documen=
tation/devicetree/bindings/virtio/mmio.yaml
> index 0aa8433f0a5eb..3ecc2ba99cfd0 100644
> --- a/Documentation/devicetree/bindings/virtio/mmio.yaml
> +++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
> @@ -33,6 +33,14 @@ properties:
>      description: Required for devices making accesses thru an IOMMU.
>      maxItems: 1
>=20
> +  iommu-ranges:

[Severity: Medium]
Should iommu-ranges be defined as an unprefixed property privately inside
virtio/mmio.yaml?

Usable IOVA ranges for a device behind an IOMMU are a generic IOMMU master
concept, not specific to virtio,mmio.  Defining an unprefixed iommu-ranges
locally risks an ABI collision with any future common IOMMU schema.

Per Documentation/devicetree/bindings/writing-bindings.rst, common
properties belong in a shared binding and device-specific ones need a
vendor prefix.  Existing mechanisms like memory-region with iommu-addresses
(parsed by of_iommu_get_resv_regions()) already express IOVA constraints.

> +    $ref: /schemas/types.yaml#/definitions/uint32-matrix

[Severity: Low]
Does this bare uint32-matrix reference need inner items bounds on
iommu-ranges?

Each entry encodes an address and a size, so every valid tuple has at least
two cells.  Without an inner items constraint such as minItems: 2 (and an
upper maxItems bound), dtbs_check accepts malformed single-cell entries
that omit the size.

> +    description: |
> +      Usable I/O virtual address ranges for the device. Each range is
> +      encoded as an address followed by a size, using the parent bus's
> +      #address-cells and #size-cells values. The address is translated
> +      through the device tree bus hierarchy.

[Severity: Medium]
Can iommu-ranges use the parent MMIO bus's #address-cells/#size-cells and
bus-hierarchy translation for IOVAs?

Bus-hierarchy translation is ambiguous between MMIO ranges and dma-ranges,
and neither fits IOVAs.  Parent MMIO ranges only map CPU registers, so
of_translate_address() fails with OF_BAD_ADDR or adds an MMIO offset, while
iommu/iommu.txt specifies that parent dma-ranges are ignored with iommus.

Tying cell widths to the parent MMIO bus also prevents encoding 64-bit
IOVAs when a virtio,mmio node sits on a 1-cell MMIO bus, such as
iofpga-bus@300000000 in arch/arm64/boot/dts/arm/foundation-v8.dtsi.

[Severity: Low]
Should this schema add a dependentRequired rule requiring iommus whenever
iommu-ranges is present?

This binding covers plain virtio,mmio devices, IOMMU masters, and
virtio-iommu providers with #iommu-cells.  Without dependentRequired
linking iommu-ranges to iommus (and excluding #iommu-cells nodes),
dtbs_check accepts iommu-ranges on nodes that are not behind an IOMMU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D2
