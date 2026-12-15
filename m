Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343447;
	b=V0pH1BzVgmG0ho++xPFtmvAfEI16QReDrQdEXs0za02CKcCOXURKhyv4f0K4OJozAoQp
	 E/VYwNJoCJqzLspi1z27G7PWdGPQwnywuWq5hDODTaS5H2dEdxOF9AvQm9WDevsY86SPS
	 hVzS0RR8zaED2ZP1U7GjemP9Z6H8Vt3U3mSdhXeobR50roctc9r72wUaNyYK0ytYdos0E
	 ZUaFRSE9VDVXea2KgvUnzi0TjikXJ+zuqp0tvixQUXd+sn4EGPSoTnKYPbhs2NCQe5eDd
	 9J9iYhbFZ/jpbtUDuOMaQzniWFPOOiV74ht3aSsJSP9bq2BwapfIqw0v/LIr4nhCsqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3+csNSjwv/Fi21RF1f2Usl8agxKF4urNZ1QUF5BaUO4=;
	b=IoHj7W8fKXz0SAx3+R28zveJNhRLQ2/rEDrhu15KcCSTplBgb56obAAO1OhieWZDLc1Y
	 ZM+dtN2STYKhqbXiB2bmsJDCHOcSU8+g+jZXvydNXqP880OHSdLFDR2p2lSkZT3zpnnMy
	 wXYVxm9Q6zKY1zaiAYxiprNeM8BfVsjFHgcFfL0QsPsh4X7ZCcs7utwHZGaERlXJTaH6V
	 BO59Uy4+sGenm6zgdmunzaq7Uw1QqMufT1cy0Nao0LP3QwCjRrJm+NnTqVuSfcK73q/Jg
	 vUlW268hGbGCzCZ8fCDcKTyIKqBF7VcgSP8IcFXxvJJMutPARxLEMAIzriEzTSJkxKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUIi2utu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C441C606A322
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 14:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUIi2utu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 834DB1F01564;
	Tue, 15 Dec 2026 14:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343447;
	bh=3+csNSjwv/Fi21RF1f2Usl8agxKF4urNZ1QUF5BaUO4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fUIi2utujgmlC+lh/TKLxuuIaYbz5aZidtKhoY9KKtWRpzcM6/9feOGm/+AqZSJAG
	 p2xf7Q6C8913X6tJ9d0ZYS8Nnrq3sAVDv8THcmmKuYPWC+qLcvyWEEqylV5JdDvxFR
	 DT0DkS/8VUaMYhXpXh46VLS+dVyy9yijMhf4wCxcINbIOxhWtLGirGeQpdEza9kXVa
	 4Izjm79df5Fhh1eH2f6NXDRz8zHcJvhZfqBL5XycY4OHRDhf0LLFO5P8d8w0zOCzM6
	 toRWpy/N5/dVR0MiDVt/zXZqazzh2/UAIa4tiAGbBpJaMZ1aCd5xunuTUFI3wLlu7j
	 qgxD4wfaqXmow==
Message-ID: <sashiko-outbox-270760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 00/11] mm/virtio: skip redundant zeroing of
 host-zeroed reported pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: virtualization@lists.linux.dev, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <cover.1796055726.git.mst@redhat.com>
References: <cover.1796055726.git.mst@redhat.com>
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
Date: Tue, 15 Dec 2026 14:04:07 +0000

Sashiko has finished reviewing this 11-patch series:

- Patches 7 and 9: no issues found.
- Patch 1 ("virtio_ring: add virtqueue_enable_cb_delayed_max"): 10
  potential issues (1 High, 5 Medium, 4 Low)
- Patch 2 ("virtio_balloon: submit reported pages as individual..."): 4
  potential issues (1 High, 1 Medium, 2 Low)
- Patch 3 ("hibernation: clear PG_reported before saving image"): 4
  potential issues (1 High, 2 Medium, 1 Low)
- Patch 4 ("mm: add PG_zeroed page flag and buddy merge tracking"): 6
  potential issues (4 Medium, 2 Low)
- Patch 5 ("hibernation: clear zeroed free pages before saving t..."): 1
  potential issue (1 High)
- Patch 6 ("mm: page_reporting: support host-zeroed reported pages"): 2
  potential issues (2 Medium)
- Patch 8 ("mm: skip zeroing of pre-zeroed order-0 user pages"): 3
  potential issues (2 Medium, 1 Low)
- Patch 10 ("virtio_balloon: add DEVICE_INIT_REPORTED feature"): 2
  potential issues (2 Medium)
- Patch 11 ("mm: page_reporting: add flush parameter"): 3 potential
  issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1-6, 8,
10, and 11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com
