Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486787;
	b=1pUqNi1OyR8He4fDCys/mfUFaVhbLeGPtY34A+Hru1irKERWqneMLuEVuWv/NAqJpQOh
	 FerO42KF43x+3WWleySl2vAgBFrnRci5Zt4dNAxjiTWdNcjWvwoVsG7sigyF2/td/IpZx
	 ciIZauZfGxHP/15eTNL9IlukgzQ2zsgESyPZ/6fyRwSv85EekfLYNxo1fKAkVCP+czoHz
	 SD9GbMrF/2SOMg+0gzQqrXNPZdfVTyEjADVKL2GsAqTnyjXTZctpoyCgJYm+88MXtL6Xg
	 I48oN3jyz5YFNVnkVvjPBqi8FaXmY0AxQUCfQqTUMhrmvkdDvABpXTcgnJ94+TrvzDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486787;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=i+G7HnkVA0glO57wwHmki3ExCF4rjOjYyZYI8vPt8Ag=;
	b=kF4K4PCL52nIqtcx0s+hlPwMTgnUYEzCSdzFWkBNLVBQnfikMCti5EJkvHjRpbTp2FBl
	 0xrVLcDhndQBoVJaL2637adSD/t8nBJS+AGUu0GLvJaBdwWSEjMPiAVfwyb486sZRc9o7
	 K7eCrIbHzIRBjLnjZ7DwlQRjRzP/E2UAi8xIB/e6QbgHD5hgm2rKcK4uwaGwbWLmq2X/5
	 lSLKaokKVOXpV3uIGW5sgSuGDdG3TYJ76Zsi852WhWrxwHGhWkld0ywzmTpfJzB/ukzWM
	 UdiN7o086yA6TUc/a8TpsoSxdUKBbZM6DLnii+Fvbo96PFlVzvNQLq2Vr3V6mN3XX4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hlms58B6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025DD606A32D;
	Thu, 17 Dec 2026 05:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hlms58B6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897B01F0156D;
	Thu, 17 Dec 2026 05:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486786;
	bh=i+G7HnkVA0glO57wwHmki3ExCF4rjOjYyZYI8vPt8Ag=;
	h=From:Subject:Date:To:Cc;
	b=Hlms58B64qjTydSgrXDTzurBkcSUJtpbg90cA+DPT27PdVmxQNNIjfhWJFQmmYppg
	 AKk83Ouiozxd5YoGA5xgDkL4Ge3isHpPzCJgMap6nteyXrcQZbbnZL2/pmPLF+/Mfg
	 n7bsmhxGwthwn8Ah9DTgWWLJdefagvn8YqZD6k7lLrglLF39j96yqu6YXMUvGtyfyV
	 +HmQJaEuUl0OoOamMH8FN4AUk1KCdCGptV/U9j+fr4D8KUpjefkzvzr4Q4rNPwDC65
	 NrRusJwF4mfl4j6FMAVNKI1uFjiB3v7K6iSPNUIqihWhCSKtYwfXhBn2w+fjjkMku+
	 6V+j72uQ9m7XQ==
From: Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v3 00/14] drm: add a generic dev_type sysfs attribute
Date: Wed, 16 Dec 2026 23:52:43 -0600
Message-Id: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7RhKsagr72FYlHaAMaGQthIM4
 e4WPIDLl7z//gqBPFOAe7aCp5kDjy6BPGVgeu06QraJocgLJYr8inqwGKLu2HVo/YCOlogqFxc
 tlTRVKSFNJ08tL0f2Wf84vJsXmbi3dqPnEEf/OX5nsXt/LmaBAo26tZVubFMK+Uja2YwD1Nu2f
 QEmN3USyAAAAA==
X-Change-ID: 20261208-amd-staging-drm-next-6015a363c743
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Zack Rusin <zack.rusin@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 Gurchetan Singh <gurchetansingh@chromium.org>, 
 Chia-I Wu <olvaffe@gmail.com>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>, 
 Oded Gabbay <ogabbay@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: Mario Limonciello <superm1@kernel.org>, Lijo Lazar <lijo.lazar@amd.com>, 
 Ian Forbes <ian.forbes@broadcom.com>, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, virtualization@lists.linux.dev, 
 spice-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 nova-gpu@lists.linux.dev
X-Mailer: b4 0.16.0

Userspace has no generic way to tell whether a DRM or accel device is
integrated into the host SoC, discrete, or virtual.  This series adds a
dev_type file on card, render, and accel nodes that reads "integrated",
"discrete", or "virtual", and has amdgpu, i915, xe, radeon, nouveau,
vmwgfx, virtio, qxl, vkms, amdxdna, nova, and tyr report it.

The file is not present for drivers that don't set the type.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
Changes in v3:
- Rename the sysfs attribute from gpu_type to dev_type (and enum
  drm_gpu_type to drm_dev_type), expose it on accel nodes as well as
  card and render nodes, and report it in amdxdna, as suggested by Lijo
  Lazar.
- Add an inline drm_dev_set_type() helper (and Rust drm::DeviceType /
  UnregisteredDevice::set_type() bindings) and use it across C and Rust
  drivers (including nova and tyr), as suggested by Matthew Brost and
  Jani Nikula.
- Add DRM_DEV_TYPE_VIRTUAL ("virtual") as requested by Ian Forbes, and
  report it in vmwgfx, virtio, qxl, and vkms.
- Clarify documentation to describe host SoC locality (integrated vs
  discrete vs virtual).
- Pick up Christian König's Reviewed-by on amdgpu and radeon, and
  Acked-by on i915, xe, and nouveau (and Matthew Brost's Reviewed-by on
  xe).
- Link to v2: https://patch.msgid.link/20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com

Changes in v2:
- Replace the amdgpu-only apu file with a generic gpu_type file in the
  DRM core, as suggested by Alex.
- Report "integrated" or "discrete" from an enum, and hide the file
  when the driver does not set it.
- Convert i915, xe, radeon and nouveau as well as amdgpu.
- Link to v1: https://patch.msgid.link/20261208-amd-staging-drm-next-v1-1-c69f7abdb413@amd.com

To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Alex Deucher <alexander.deucher@amd.com>
To: Christian König <christian.koenig@amd.com>
To: Jani Nikula <jani.nikula@linux.intel.com>
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Tvrtko Ursulin <tursulin@ursulin.net>
To: Matthew Brost <matthew.brost@intel.com>
To: Thomas Hellström <thomas.hellstrom@linux.intel.com>
To: Lyude Paul <lyude@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
To: Zack Rusin <zack.rusin@broadcom.com>
To: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
To: David Airlie <airlied@redhat.com>
To: Gerd Hoffmann <kraxel@redhat.com>
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>
To: Gurchetan Singh <gurchetansingh@chromium.org>
To: Chia-I Wu <olvaffe@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>
To: Melissa Wen <melissa.srw@gmail.com>
To: Oarora Etimis <oaroraetimis@gmail.com>
To: Min Ma <mamin506@gmail.com>
To: Lizhi Hou <lizhi.hou@amd.com>
To: Oded Gabbay <ogabbay@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>
To: Boqun Feng <boqun@kernel.org>
To: Gary Guo <gary@garyguo.net>
To: Björn Roy Baron <bjorn3_gh@protonmail.com>
To: Benno Lossin <lossin@kernel.org>
To: Andreas Hindborg <a.hindborg@kernel.org>
To: Alice Ryhl <aliceryhl@google.com>
To: Trevor Gross <tmgross@umich.edu>
To: Daniel Almeida <daniel.almeida@collabora.com>
To: Tamir Duberstein <tamird@kernel.org>
To: Alexandre Courbot <acourbot@nvidia.com>
To: Onur Özkan <work@onurozkan.dev>
Cc: Lijo Lazar <lijo.lazar@amd.com>
Cc: Ian Forbes <ian.forbes@broadcom.com>
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: amd-gfx@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Cc: nouveau@lists.freedesktop.org
Cc: virtualization@lists.linux.dev
Cc: spice-devel@lists.freedesktop.org
Cc: rust-for-linux@vger.kernel.org
Cc: nova-gpu@lists.linux.dev

---
Mario Limonciello (14):
      drm/sysfs: add a dev_type attribute
      drm/amdgpu: report the device type
      drm/i915: report the device type
      drm/xe: report the device type
      drm/radeon: report the device type
      drm/nouveau: report the device type
      drm/vmwgfx: report the device type
      drm/virtio: report the device type
      drm/qxl: report the device type
      drm/vkms: report the device type
      accel/amdxdna: report the device type
      rust: drm: add DeviceType and UnregisteredDevice::set_type()
      drm/nova: report the device type
      drm/tyr: report the device type

 Documentation/ABI/testing/sysfs-class-drm | 11 ++++++++
 drivers/accel/amdxdna/amdxdna_pci_drv.c   |  2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c   |  3 ++
 drivers/gpu/drm/drm_sysfs.c               | 46 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/i915/i915_driver.c        |  3 ++
 drivers/gpu/drm/nouveau/nouveau_drm.c     | 10 +++++++
 drivers/gpu/drm/nova/driver.rs            |  3 +-
 drivers/gpu/drm/qxl/qxl_drv.c             |  2 ++
 drivers/gpu/drm/radeon/radeon_drv.c       |  3 ++
 drivers/gpu/drm/tyr/driver.rs             |  3 +-
 drivers/gpu/drm/virtio/virtgpu_drv.c      |  2 ++
 drivers/gpu/drm/vkms/vkms_drv.c           |  2 ++
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c       |  2 ++
 drivers/gpu/drm/xe/xe_device.c            |  3 ++
 include/drm/drm_device.h                  | 42 ++++++++++++++++++++++++++++
 rust/helpers/drm.c                        |  7 +++++
 rust/kernel/drm/device.rs                 | 28 +++++++++++++++++++
 rust/kernel/drm/mod.rs                    |  1 +
 18 files changed, 171 insertions(+), 2 deletions(-)
---
base-commit: 3e35b724b6b352cc8c251014306ed73a968f38f4
change-id: 20261208-amd-staging-drm-next-6015a363c743

Best regards,
--  
Mario Limonciello <superm1@kernel.org>

